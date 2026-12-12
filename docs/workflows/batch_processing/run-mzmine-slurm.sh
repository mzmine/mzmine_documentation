#!/usr/bin/env bash
#SBATCH --job-name=mzmine-features
#SBATCH --cpus-per-task=2
#SBATCH --mem=4G
#SBATCH --time=00:10:00

# Runs one saved mzmine batch on one input and checks the exported feature table.
# Requires mzmine 4.11.15 or newer (-max-runtime is not available in 4.11.0).
#
# Site settings, exported in the submitting shell (paths as seen from the compute node):
#   MZMINE_BIN             mzmine launcher, e.g. bin/mzmine in the unpacked portable folder
#   MZMINE_CLI_TOKEN_FILE  private file that contains an mzio CLI token, or
#   MZMINE_USER_FILE       a provisioned .mzuser4 user file (set exactly one of the two)
#   MZMINE_PROXY           optional, passed to mzmine as -proxy
#   MZMINE_TEMP_PARENT     optional, disk-backed scratch for mzmine temporary files
#                          (default: $TMPDIR, then /tmp)

set -euo pipefail

if [[ $# -ne 3 ]]; then
  printf 'Usage: %s method.mzbatch input.mzML new-result-directory\n' "$0" >&2
  exit 2
fi

: "${MZMINE_BIN:?Set MZMINE_BIN to the mzmine launcher}"
token_file=${MZMINE_CLI_TOKEN_FILE:-}
user_file=${MZMINE_USER_FILE:-}
if [[ -n "$token_file" && -n "$user_file" ]] || [[ -z "$token_file" && -z "$user_file" ]]; then
  printf 'Set exactly one of MZMINE_CLI_TOKEN_FILE and MZMINE_USER_FILE.\n' >&2
  exit 2
fi
batch=$1
input=$2
if [[ ! -x "$MZMINE_BIN" || ! -r "$batch" || ! -f "$input" || ! -r "$input" ]]; then
  printf 'Check the mzmine launcher, batch and input paths.\n' >&2
  exit 2
fi

# The token is read here on the compute node, so it is not part of the sbatch arguments or
# the job environment. mzmine accepts it only as a command-line argument, so it is visible
# in the process list of the compute node while mzmine runs.
if [[ -n "$token_file" ]]; then
  [[ -r "$token_file" ]] || { printf 'Cannot read MZMINE_CLI_TOKEN_FILE.\n' >&2; exit 2; }
  token=$(<"$token_file")
  token=${token//[[:space:]]/}
  [[ -n "$token" ]] || { printf 'MZMINE_CLI_TOKEN_FILE is empty.\n' >&2; exit 2; }
  sign_in=(-cli-token "$token")
else
  [[ -r "$user_file" ]] || { printf 'Cannot read MZMINE_USER_FILE.\n' >&2; exit 2; }
  sign_in=(-user "$user_file")
fi
proxy=()
if [[ -n "${MZMINE_PROXY:-}" ]]; then
  proxy=(-proxy "$MZMINE_PROXY")
fi

umask 077
mkdir -- "$3"
result_dir=$(cd -- "$3" && pwd -P)
# -memory none keeps data in memory-mapped files here: use disk-backed storage, not tmpfs.
scratch_dir=$(mktemp -d "${MZMINE_TEMP_PARENT:-${TMPDIR:-/tmp}}/mzmine.XXXXXXXX")
trap 'rm -rf -- "$scratch_dir"' EXIT
# On scancel or the Slurm time limit, Slurm sends SIGTERM before SIGKILL. Exiting from the
# TERM trap runs the EXIT trap, so the scratch directory is removed after mzmine stops.
trap 'exit 143' TERM

# Keep the Java heap below the example allocation and leave time for mzmine to exit.
export JAVA_TOOL_OPTIONS="${JAVA_TOOL_OPTIONS:+$JAVA_TOOL_OPTIONS }-Xmx2g"

"$MZMINE_BIN" "${sign_in[@]}" ${proxy[@]+"${proxy[@]}"} -batch "$batch" -input "$input" \
  -output "$result_dir/features" -threads "${SLURM_CPUS_PER_TASK:-2}" \
  -memory none -temp "$scratch_dir" -max-runtime 8m

csv="$result_dir/features_full_feature_table.csv"
python3 - "$csv" "$input" <<'PY'
import csv
from pathlib import Path
import sys

table, raw_file = map(Path, sys.argv[1:])
if not table.is_file():
    sys.exit(f"Missing feature table: {table}")
with table.open(newline="", encoding="utf-8-sig") as stream:
    reader = csv.reader(stream, strict=True)
    columns = next(reader, [])
    required = {"id", "mz", "rt", f"datafile:{raw_file.name}:feature_state"}
    if not required.issubset(columns):
        sys.exit(f"Unexpected columns in feature table: {table}")
    id_column = columns.index("id")
    feature_count = 0
    for row in reader:
        if len(row) != len(columns) or not row[id_column].isdigit():
            sys.exit(f"Invalid feature row at CSV line {reader.line_num}: {table}")
        feature_count += 1
    if feature_count == 0:
        sys.exit(f"Feature table has no data rows: {table}")
print(f"Verified {feature_count} feature rows from {raw_file.name} in {table}")
PY
