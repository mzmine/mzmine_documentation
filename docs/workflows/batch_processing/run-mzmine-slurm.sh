#!/usr/bin/env bash
#SBATCH --job-name=mzmine-features
#SBATCH --cpus-per-task=2
#SBATCH --mem=4G
#SBATCH --time=00:10:00

set -euo pipefail

if [[ $# -ne 3 ]]; then
  printf 'Usage: %s method.mzbatch input.mzML new-result-directory\n' "$0" >&2
  exit 2
fi

: "${MZMINE_BIN:?Set MZMINE_BIN to the mzmine executable}"
: "${MZMINE_USER_FILE:?Set MZMINE_USER_FILE to a provisioned .mzuser4 on the cluster}"
batch=$1
input=$2
if [[ ! -x "$MZMINE_BIN" || ! -r "$MZMINE_USER_FILE" || ! -r "$batch" || ! -f "$input" || ! -r "$input" ]]; then
  printf 'Check the mzmine executable, user file, batch and input paths.\n' >&2
  exit 2
fi

umask 077
mkdir -- "$3"
result_dir=$(cd -- "$3" && pwd -P)
scratch_dir=$(mktemp -d "${SLURM_TMPDIR:-${TMPDIR:-/tmp}}/mzmine.XXXXXXXX")
trap 'rm -rf -- "$scratch_dir"' EXIT

# Keep the Java heap below the example allocation and leave time for mzmine to exit.
export JAVA_TOOL_OPTIONS="${JAVA_TOOL_OPTIONS:+$JAVA_TOOL_OPTIONS }-Xmx2g"

"$MZMINE_BIN" -user "$MZMINE_USER_FILE" -batch "$batch" -input "$input" \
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
