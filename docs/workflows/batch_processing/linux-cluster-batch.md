---
title: Run and verify an unattended mzmine batch with Slurm
description: Submit a saved mzmine batch to a Linux cluster, check its log and feature table, and rerun the same method with different input.
---

# Run and verify an unattended mzmine batch with Slurm

Submit a saved `.mzbatch` method to Slurm, inspect the job’s exit status and feature table,
then run the same method on a second input. The example processes one LC-MS mzML file per
job. It detects chromatographic features and writes a CSV that identifies the input file
in its column headers.

## Prepare the method and input files

1. Download the [mzmine 4.11 example batch](linux-cluster-example-4.11.mzbatch) and the
   [Slurm job script](run-mzmine-slurm.sh). The batch defines nine steps from import through
   the **Export to CSV file (modular)** module. The job supplies the input and output paths.
2. Download these two short LC-MS workshop files. The links point to a fixed revision of the
   [mzmine test data](https://github.com/mzmine/mzmine/tree/0e95d57af6d7ddcf75cc4fe807c6c85aedc39026/mzmine-community/src/test/resources/rawdatafiles/integration_tests/workshop_dataset).

   | Job | Input | Size |
   | --- | --- | ---: |
   | A | [171103_PMA_TK_QC_04-4to5min.mzML](https://raw.githubusercontent.com/mzmine/mzmine/0e95d57af6d7ddcf75cc4fe807c6c85aedc39026/mzmine-community/src/test/resources/rawdatafiles/integration_tests/workshop_dataset/171103_PMA_TK_QC_04-4to5min.mzML) | 4.0 MB |
   | B | [171103_PMA_TK_QC_05-4to5min.mzML](https://raw.githubusercontent.com/mzmine/mzmine/0e95d57af6d7ddcf75cc4fe807c6c85aedc39026/mzmine-community/src/test/resources/rawdatafiles/integration_tests/workshop_dataset/171103_PMA_TK_QC_05-4to5min.mzML) | 4.1 MB |

3. Put the four files in a shared working directory that the login node and compute nodes can
   read and write. The script needs Bash, Python 3 and a mzmine installation on the compute nodes.
   Keep the provisioned `.mzuser4` file private and pass its path through `MZMINE_USER_FILE`.
   The file must provide a valid license on the selected compute node. An offline license is
   bound to one computer, so constrain a job using that license to the node where it was provisioned.
   [Install mzmine on Linux](../../install_linux.md) · [Select a CLI user](../../commandline_tool.md#selecting-a-user) · [Offline licensing](../../services/users.md#offline-use)

## Submit the first job

From your working directory on the login node, adjust the two paths and run the commands below.

```bash
export MZMINE_BIN=/opt/mzmine/bin/mzmine
export MZMINE_USER_FILE=/absolute/private/path/user.mzuser4
work="$PWD"
mkdir -p -m 700 "$work/logs" "$work/results"

job_a=$(sbatch --parsable --output="$work/logs/%x-%j.log" \
  "$work/run-mzmine-slurm.sh" "$work/linux-cluster-example-4.11.mzbatch" \
  "$work/171103_PMA_TK_QC_04-4to5min.mzML" "$work/results/run-a")
printf '%s\n' "$job_a"
```

If your site requires an account or partition, supply the corresponding `sbatch` options.
The example requests two CPUs, 4 GiB of memory and a ten-minute time limit. Its 2 GiB
Java heap leaves memory for other parts of the process. mzmine stops after eight minutes
so it has time to exit before Slurm ends the job.
[Slurm submission options](https://slurm.schedmd.com/sbatch.html) · [mzmine runtime and exit codes](../../commandline_tool.md#max-runtime)

## Check the log and output

A job ID tells you Slurm accepted the submission. Check the queue first and the final record
after the job leaves the queue.

```bash
job_a_id="${job_a%%;*}"
squeue -j "$job_a_id"
sacct -j "$job_a_id" --format=JobID,State,ExitCode
tail -n 10 "$work/logs/mzmine-features-$job_a_id.log"
```

Look for **COMPLETED** with exit code **0:0** and a line beginning **Verified** in the log.
The script checks that `results/run-a/features_full_feature_table.csv` contains an ID,
an *m/z*, a retention time column and the expected input file’s columns. It also checks
that the table contains feature rows. If mzmine exits with an error or the table fails a
check, read the job log and correct the reported problem before submitting to a fresh result
directory. [Slurm job accounting](https://slurm.schedmd.com/sacct.html)

## Repeat with the second input

Change the mzML file and the destination. Keep the method and script the same.

```bash
job_b=$(sbatch --parsable --output="$work/logs/%x-%j.log" \
  "$work/run-mzmine-slurm.sh" "$work/linux-cluster-example-4.11.mzbatch" \
  "$work/171103_PMA_TK_QC_05-4to5min.mzML" "$work/results/run-b")
job_b_id="${job_b%%;*}"
printf '%s\n' "$job_b_id"
```

After job B finishes, check its status, log and CSV in the same way. The expected output is
`results/run-b/features_full_feature_table.csv` with the second input file’s name in its
headers. Save the batch, job script, input paths and both logs so you can reproduce the run.

For a new dataset, first run a small representative input using your saved method.
Check the expected input, output files and one feature before submitting the full job.
Adjust the time, memory and temporary storage to the larger workload.
[Save a batch from mzmine](batch-processing.md) · [CLI input and output overrides](../../commandline_tool.md#argument-table) · [Performance options](../../performance.md)

!!! info "Verification of the example"

    mzmine 4.11.0 on Apple Silicon macOS produced 145 feature rows from file A and 137 from file B.
    Slurm 23.11.4 on Ubuntu 24.04 ran the job script with those two captured CSVs to verify
    submission, logging, accounting and output checks. A full mzmine run with a provisioned
    user under Linux Slurm is pending.
