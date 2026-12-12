---
title: Run and verify an unattended mzmine batch with Slurm
description: Reuse the settings from a finished mzmine analysis on a Linux cluster with Slurm. Submit the same batch for two inputs and verify each feature table.
---

# Run and verify an unattended mzmine batch with Slurm

To repeat a finished mzmine analysis on a Linux cluster, save its processing steps as a
`.mzbatch` file and submit that file to Slurm with each new input. The batch contains the
method. The job script supplies the input and result directory. At the end you should
have two job records and two feature tables, each labelled with its own input file.
If you want to try the supplied batch and two small mzML files, start with the
[cluster requirements](#check-what-your-cluster-needs).

!!! info "Where this example was tested"

    mzmine 4.11.0 produced the reference CSVs on Apple Silicon macOS. On Ubuntu 24.04,
    Slurm 23.11.4 replayed those CSVs to test submission, job accounting and output checks.
    The replay did not start mzmine, so the sign-in with `-user` or `-cli-token`, the
    `-max-runtime` limit and mzmine itself on a Linux compute node were not exercised.

## Get the batch from a finished analysis {#run-your-own-saved-batch}

If you already have the `.mzbatch` that produced the result, open it in
**Project → Batch mode → Load** and check its import and export settings in step 3.
If the settings exist only in the finished mzmine project, recover them from the
feature list.

1. If your current batch queue contains work you need, save it first in **Project → Batch mode**.
2. In **Feature lists**, right-click the finished feature list. Choose **Show feature list
   summary → Open in batch queue**. Review any warning about skipped steps, then confirm
   **Overwriting batch?**. If a necessary step was skipped, restore it if it can run
   headlessly and rerun a small known input to verify the result before moving to the cluster.
3. Check that the queue starts with **Import MS data** and that downstream steps use
   the files and feature lists produced by this run. The example script expects **Export to CSV
   file (modular)** with a comma as the field separator. Add that export if needed and
   set it to export the list created by the previous step. If you use another format,
   adapt the script's output check to the file and columns your method produces.
4. Click **Save** to write the `.mzbatch`, then **Cancel** to close the editor. If a
   step uses a library, metadata file or another external resource, check its path on
   the cluster. See [recreating a batch from processed results](batch-processing.md#recreating-a-batch-from-processed-results).

Each example job processes one file independently. For a method that aligns features
across injections, keep the group together in one mzmine run and adapt the script's
single-file input and output check. See the [CLI input syntax](../../commandline_tool.md#argument-table).

## Check what your cluster needs

- On the **login node**, you need access to `sbatch` to submit jobs, `squeue` to check the queue
  and `sacct` to read completed job records. Check which
  [account and partition options](https://slurm.schedmd.com/sbatch.html) your site requires.
- On the **compute nodes**, the script needs Bash, Python 3 and mzmine **4.11.15 or newer**.
  The script limits the run time with [`-max-runtime`](../../commandline_tool.md#max-runtime),
  which first shipped in mzmine 4.11.15. mzmine 4.11.0 does not recognize this option and
  runs without the limit.
- A **disk-backed scratch directory** for mzmine's temporary files. See
  [temporary storage](#temporary-storage).
- A **sign-in** that works on the compute nodes. See [sign in on the compute nodes](#sign-in-on-the-compute-nodes).

### Install mzmine without administrator rights

Cluster users usually cannot install the `.deb` or `.rpm` package described in the
[Linux installation](../../install_linux.md). Instead, download
`mzmine_Linux_portable_<version>.zip` from the
[mzmine releases](https://github.com/mzmine/mzmine/releases) and unpack it on shared storage
that the compute nodes can read. The launcher is the file `bin/mzmine` inside the unpacked
folder. To find its full path, run `find /path/to/unpacked-folder -path '*/bin/mzmine'`.
Use that path as `MZMINE_BIN`. Alternatively, ask your cluster administrators to provide
mzmine centrally.

### Sign in on the compute nodes

The script signs in with one of two mechanisms from the [CLI user setup](../../commandline_tool.md#selecting-a-user).
Set exactly one of them before submitting.

- **CLI token** (`MZMINE_CLI_TOKEN_FILE`): create a [CLI token](../../services/users.md#cli-tokens)
  and save it in a file that only you can read, for example with `chmod 600`. Each run claims
  a license from your license pool. The script reads the file on the compute node, so the
  token is not part of the `sbatch` arguments, which `sacct` can show, or of the job
  environment. mzmine accepts the token only as a command-line argument, so while mzmine runs,
  the token is visible in the compute node's process list. mzmine also writes its command
  line, including the token, to the job log and to an `mzmine_*.log` file in your home
  directory. Keep these logs private and revoke the token if one is shared.
- **User file** (`MZMINE_USER_FILE`): a private `.mzuser4` file. For an online user, mzmine
  refreshes the user and claims a license at startup. This needs outbound HTTPS from the
  compute node. If your site requires a proxy, set `MZMINE_PROXY`; the script passes it to
  mzmine as `-proxy`. An [offline license](../../services/users.md#offline-use) needs no
  internet but is bound to the Machine ID of one computer. If you use one, run both jobs on
  that node with your site's Slurm options.

The CLI token also needs outbound HTTPS, or `MZMINE_PROXY`, from the compute node.

### Temporary storage

The script runs mzmine with `-memory none`, so mzmine keeps scan and feature data in
memory-mapped files in its [temporary directory](../../performance.md#temporary-files). Put
this directory on disk-backed storage. If it is RAM-backed (tmpfs), the mapped data can count
against the job's `--mem` limit and the job can run out of memory. Set `MZMINE_TEMP_PARENT` to a
disk-backed scratch directory. Otherwise, the script uses `$TMPDIR` and then `/tmp`. Some sites
provide a per-job scratch variable, such as `SLURM_TMPDIR`. Such variables are a site
convention, not part of Slurm, so check your site documentation.

## Stage the method and inputs {#prepare-the-method-and-input-files}

With your own batch and inputs, download the script in step 1 and go to step 3.

1. Download the [mzmine 4.11 example batch](linux-cluster-example-4.11.mzbatch) and
   [Slurm job script](run-mzmine-slurm.sh). The batch detects chromatographic features and ends
   with **Export to CSV file (modular)**. The script sets the input file and output path for each run.

    !!! warning "Use the example batch only with the example files"

        The example batch limits the chromatogram builder to retention times of 4–5 min to
        match the cropped test files. Do not reuse it for real data. Use the batch saved
        from your own analysis instead.

2. Download the two files below from this fixed revision of the
   [mzmine workshop data](https://github.com/mzmine/mzmine/tree/0e95d57af6d7ddcf75cc4fe807c6c85aedc39026/mzmine-community/src/test/resources/rawdatafiles/integration_tests/workshop_dataset).

    | Job | Input | Size |
    | --- | --- | ---: |
    | A | [171103_PMA_TK_QC_04-4to5min.mzML](https://raw.githubusercontent.com/mzmine/mzmine/0e95d57af6d7ddcf75cc4fe807c6c85aedc39026/mzmine-community/src/test/resources/rawdatafiles/integration_tests/workshop_dataset/171103_PMA_TK_QC_04-4to5min.mzML) | 4.0 MB |
    | B | [171103_PMA_TK_QC_05-4to5min.mzML](https://raw.githubusercontent.com/mzmine/mzmine/0e95d57af6d7ddcf75cc4fe807c6c85aedc39026/mzmine-community/src/test/resources/rawdatafiles/integration_tests/workshop_dataset/171103_PMA_TK_QC_05-4to5min.mzML) | 4.1 MB |

3. Put the script, batch and inputs in one working directory on a shared filesystem. The login
   and compute nodes must be able to read the files and write logs and results there.

## Submit the first job

Open a Bash shell on the login node and change to the working directory. Replace the
placeholder paths with the mzmine launcher and your private token file as seen from the
compute node. To sign in with a user file instead, set `MZMINE_USER_FILE` and leave out
`MZMINE_CLI_TOKEN_FILE`. If your site requires a proxy, scratch directory, account, partition
or node options, set them as well. For your own data, set `batch` to your saved method and
replace the example mzML filename with your first input before submitting.

```bash
export MZMINE_BIN=/shared/path/mzmine/bin/mzmine
export MZMINE_CLI_TOKEN_FILE=/absolute/private/path/mzmine-cli-token
# export MZMINE_USER_FILE=/absolute/private/path/user.mzuser4
# export MZMINE_PROXY=http://proxy.example.org:3128
# export MZMINE_TEMP_PARENT=/disk-backed/scratch/path
work="$PWD"
mkdir -p -m 700 "$work/logs" "$work/results"
batch="$work/linux-cluster-example-4.11.mzbatch"

job_a=$(sbatch --parsable --output="$work/logs/%x-%j.log" \
  "$work/run-mzmine-slurm.sh" "$batch" \
  "$work/171103_PMA_TK_QC_04-4to5min.mzML" "$work/results/run-a")
job_a_id="${job_a%%;*}"
printf '%s\n' "$job_a_id"
```

A job ID means Slurm accepted the submission. Keep the shell open for the following commands
and save the ID with your run records. The script creates `results/run-a`, so use a fresh
destination if you repeat the command.

The script requests two CPUs, 4 GiB of memory and ten minutes of wall time. It allocates a 2 GiB
Java heap and sets [mzmine's runtime limit](../../commandline_tool.md#max-runtime) to eight
minutes, leaving time for mzmine to exit before Slurm ends the job. The runtime limit needs
mzmine 4.11.15 or newer.

## Check the log and output

Check the queue. If the job is pending or running, wait for it to leave the queue before
checking the final status.

```bash
squeue -j "$job_a_id"
```

Once it leaves the queue, read the job record and the end of the log. If the record has
yet to appear, retry `sacct` after Slurm accounting updates. See the
[`sacct` status and exit code reference](https://slurm.schedmd.com/sacct.html).

```bash
sacct -j "$job_a_id" --format=JobID,State,ExitCode
tail -n 10 "$work/logs/mzmine-features-$job_a_id.log"
```

Check both the job record and the result:

1. In `sacct`, find the line for the submitted job ID. Its state should be **COMPLETED**
   and its exit code **0:0**.
2. In the log, find the **Verified** line naming `171103_PMA_TK_QC_04-4to5min.mzML`.
   Open `results/run-a/features_full_feature_table.csv`. Look for at least one feature
   row and a column named `datafile:171103_PMA_TK_QC_04-4to5min.mzML:feature_state`.
   The export should also contain `id`, `mz` and `rt` (retention time).

If either check fails, read the full job log. A log message about a missing table or
unexpected columns points to the export step or to the input referenced in the CSV
header. An exit code of **124:0** accompanied by a time limit message from mzmine
means mzmine reached its runtime limit. If Slurm reports **TIMEOUT**, check the
job's wall time limit. After correcting the cause, resubmit to a fresh result
directory so the new job has its own output.

## Repeat with the second input

Once job A passes, change only the mzML file and result directory. Use the same batch,
script and site-specific submission options.

```bash
job_b=$(sbatch --parsable --output="$work/logs/%x-%j.log" \
  "$work/run-mzmine-slurm.sh" "$batch" \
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
`171103_PMA_TK_QC_05-4to5min.mzML`. Open job B's table and confirm its input-specific
column contains file B's name. The reference row counts below come from mzmine 4.11.0 on macOS.

| Job | Table | Feature rows in the reference run |
| --- | --- | ---: |
| A | `results/run-a/features_full_feature_table.csv` | 145 |
| B | `results/run-b/features_full_feature_table.csv` | 137 |

With your own input, inspect at least one expected feature by *m/z* and retention time
before submitting the rest of the study. Save the mzmine version, batch, script, input
paths, job IDs and logs so you can trace each table to its run. Do not share logs from
runs that signed in with a CLI token. For larger datasets, adjust the Slurm resources and
mzmine runtime limit and check available [temporary storage](#temporary-storage).
