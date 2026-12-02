---
title: Run and verify an unattended mzmine batch with Slurm
description: Submit a saved mzmine batch to a Linux cluster, check its log and feature table, and rerun the same method with different input.
---

# Run and verify an unattended mzmine batch with Slurm

You can run a saved mzmine batch on a Linux compute node without opening the desktop
application. In this example, submit one LC-MS file to Slurm and confirm that the job
finished and wrote a feature table for that file. Then submit a second file with the same
method and confirm that each file has its own verified result.

!!! info "Where this example was tested"

    mzmine 4.11.0 processed both mzML files on Apple Silicon macOS. Slurm 23.11.4 on
    Ubuntu 24.04 was used to test submission, logging, accounting and output checks with the
    resulting CSVs. A full mzmine run with a provisioned account on a Linux compute node
    remains to be verified.

## Check what your cluster needs

- On the **login node**, you need access to `sbatch` to submit jobs, `squeue` to check the queue
  and `sacct` to read completed job records. Check which
  [account and partition options](https://slurm.schedmd.com/sbatch.html) your site requires.
- On the **compute nodes**, the script needs Bash, Python 3 and
  [mzmine 4.11 for Linux](../../install_linux.md).
- The example script signs in with `-user`. Follow the [CLI user setup](../../commandline_tool.md#selecting-a-user)
  to provision a private `.mzuser4` file with a license valid on the compute node.
  An [offline license](../../services/users.md#offline-use) is tied to one machine. If you use
  one, specify that node in both submissions using your site’s Slurm options.

## Prepare the method and input files

1. Download the [mzmine 4.11 example batch](linux-cluster-example-4.11.mzbatch) and
   [Slurm job script](run-mzmine-slurm.sh). The batch detects chromatographic features and ends
   with **Export to CSV file (modular)**. The script sets the input file and output path for each run.
2. Download the two files below from this fixed revision of the
   [mzmine workshop data](https://github.com/mzmine/mzmine/tree/0e95d57af6d7ddcf75cc4fe807c6c85aedc39026/mzmine-community/src/test/resources/rawdatafiles/integration_tests/workshop_dataset).

   | Job | Input | Size |
   | --- | --- | ---: |
   | A | [171103_PMA_TK_QC_04-4to5min.mzML](https://raw.githubusercontent.com/mzmine/mzmine/0e95d57af6d7ddcf75cc4fe807c6c85aedc39026/mzmine-community/src/test/resources/rawdatafiles/integration_tests/workshop_dataset/171103_PMA_TK_QC_04-4to5min.mzML) | 4.0 MB |
   | B | [171103_PMA_TK_QC_05-4to5min.mzML](https://raw.githubusercontent.com/mzmine/mzmine/0e95d57af6d7ddcf75cc4fe807c6c85aedc39026/mzmine-community/src/test/resources/rawdatafiles/integration_tests/workshop_dataset/171103_PMA_TK_QC_05-4to5min.mzML) | 4.1 MB |

3. Put the four downloaded files in one working directory on a shared filesystem. The login
   and compute nodes must be able to read the files and write logs and results there.

## Submit the first job

Open a Bash shell on the login node and change to the working directory. Replace the first two
paths with the mzmine executable and private user file as seen from the compute node. If your
site requires account, partition or node options, add them to the `sbatch` command.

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

A job ID means Slurm accepted the submission. Keep the shell open for the following commands
and save the ID with your run records. The script creates `results/run-a`, so use a fresh
destination if you repeat the command.

The script requests two CPUs, 4 GiB of memory and ten minutes of wall time. It allocates a 2 GiB
Java heap and sets [mzmine’s runtime limit](../../commandline_tool.md#max-runtime) to eight
minutes, leaving time for mzmine to exit before Slurm ends the job.

## Check the log and output

Check the queue. If the job is pending or running, wait for it to leave the queue before
checking the final status.

```bash
job_a_id="${job_a%%;*}"
squeue -j "$job_a_id"
```

Once it leaves the queue, read the job record and the end of the log. If the record has
yet to appear, retry `sacct` after Slurm accounting updates. See the
[`sacct` status and exit code reference](https://slurm.schedmd.com/sacct.html).

```bash
sacct -j "$job_a_id" --format=JobID,State,ExitCode
tail -n 10 "$work/logs/mzmine-features-$job_a_id.log"
```

Job A passes when its job record shows **COMPLETED** with exit code **0:0** and the log
contains a line beginning **Verified** that names `171103_PMA_TK_QC_04-4to5min.mzML`. The table
is `results/run-a/features_full_feature_table.csv`. The script reads it and checks for feature
rows and the ID, *m/z*, retention time and input-specific feature state columns.

If the job failed or the **Verified** line is missing, read the full log for the mzmine or CSV
check error. After correcting the error, submit to a new result directory so each job's files
stay with that job.

## Repeat with the second input

Change the mzML file and result directory. Use the same batch, script and site-specific
submission options.

```bash
job_b=$(sbatch --parsable --output="$work/logs/%x-%j.log" \
  "$work/run-mzmine-slurm.sh" "$work/linux-cluster-example-4.11.mzbatch" \
  "$work/171103_PMA_TK_QC_05-4to5min.mzML" "$work/results/run-b")
job_b_id="${job_b%%;*}"
printf '%s\n' "$job_b_id"
squeue -j "$job_b_id"
```

Once job B leaves the queue, check its record and log.

```bash
sacct -j "$job_b_id" --format=JobID,State,ExitCode
tail -n 10 "$work/logs/mzmine-features-$job_b_id.log"
```

Look for **COMPLETED**, **0:0** and a **Verified** line naming
`171103_PMA_TK_QC_05-4to5min.mzML`. Its table is
`results/run-b/features_full_feature_table.csv`. The reference mzmine 4.11.0 runs produced
145 feature rows from file A and 137 from file B. Save the batch, script, input paths, job IDs
and logs so you can reproduce both runs.

## Run your own saved batch

Save your method as a `.mzbatch` and start with one representative input. See
[batch processing](batch-processing.md) for how to save a method. The script's check expects
`features_full_feature_table.csv` with the columns described above. If your batch exports a
different table or format, update the script's output check to match it before submitting.
The [CLI input and output options](../../commandline_tool.md#argument-table) explain how the job
sets those paths.

Confirm that the job passes and open the output to inspect a feature before running more files.
For larger datasets, adjust the Slurm resources and mzmine runtime limit and check available
[temporary storage](../../performance.md#temporary-files).
