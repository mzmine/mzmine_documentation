---
title: LC-MS/MS lipidomics workflow for lipid annotation
description: Annotate lipids in LC-MS/MS data with mzmine. Set up DDA or DIA processing and use a worked Thermo RAW example to tell which fragments support individual chains or sum composition.
---

# Analyze LC-MS/MS lipidomics data in mzmine

How specifically can you name a lipid from an LC-MS/MS measurement? In mzmine, start with a
chromatographic feature and its associated MS/MS spectrum. **Lipid Annotation** uses the
precursor *m/z* to propose candidate lipid ions and checks their expected fragments against
the spectrum. Headgroup fragments can support the lipid class while leaving several chain
combinations consistent with the precursor mass. Chain-specific fragments can show how that
total is divided among the fatty acyl chains.

- **Learning to interpret an annotation?** [Run the plasma example](#get-the-raw-file-and-batch)
  and compare two features in the Lipid dashboard. One spectrum supports the three chains of
  **TG 16:0_18:0_18:1**. The other supports **PC 38:4**, the sum across two chains.
- **Starting with your own LC files?** [Set up a DDA or DIA lipidomics workflow](#using-your-own-data)
  for your acquisition and test it on a representative injection.
- **Already have a feature list?** [Search its associated spectra or review an existing lipid
  match](#start-from-a-feature-list). The built-in fragmentation rules work without a spectral library.

## Run the Thermo RAW plasma example {#get-the-raw-file-and-batch}

Use a fresh mzmine 4.11 project to reproduce two different levels of lipid annotation
from the same positive-ion DDA acquisition. mzmine reads this Thermo `.raw` file directly on
Windows, Linux and macOS. Follow the [installation](../../getting_started.md#install-update)
and [sign-in instructions](../../getting_started.md#sign-in-sign-up) if you are new to mzmine.

1. Download the [NIST plasma RAW file (44.8 MB)](https://massive.ucsd.edu/ProteoSAFe/DownloadResultFile?file=f.MSV000085508/raw/Raw_Spectrum_Files/Reference_pop_plasma_lipid/UDN_BG_B_P_QC-NIST_L_002_POS_22Sep16_Lola-WCSH8005.raw&forceDownload=true)
   and the [processing batch (.mzbatch)](nist-plasma-hcd-4.11.mzbatch). The RAW file contains
   the spectra. The batch stores the seven processing steps and their settings for this single
   positive-mode injection.
2. Open **Project → Batch mode**. Click **Load** and select
   `nist-plasma-hcd-4.11.mzbatch`. In **Add Batch Steps**, choose **Replace**. You can inspect
   the [plasma batch settings](#inspect-the-settings-used-in-the-example) in this queue.
3. Select **Import MS data**, the first step, and click **Setup**. Next to **File names**,
   click **Select files** and choose the downloaded `.raw` file. Click **OK** to return to the
   queue. Click **OK** in the batch window to start processing.
4. Follow progress in the task overview. When processing finishes, open the **Feature lists**
   tab on the left and look for the list ending in **eics sm r deiso**. In mzmine 4.11.0
   on macOS (Apple Silicon), it contained **2,836 feature rows**, of which **270** had
   lipid annotations.

??? note "Acquisition and file details"
    This is a NIST SRM 1950 plasma quality-control injection from a Thermo Scientific Orbitrap
    Velos Pro with reversed-phase LC and positive electrospray ionization. The instrument
    selected four DDA precursors per survey scan and fragmented each by higher-energy
    collisional dissociation (HCD, normalized collision energy 30) and ion-trap
    collision-induced dissociation (CID, 35). Kyle and colleagues describe the full acquisition
    in the [dataset paper](https://doi.org/10.1038/s41597-021-00894-y). The file is available under
    CC0 in [MassIVE deposit MSV000085508](https://doi.org/10.25345/C5P11F).

    The RAW is 44,805,896 bytes. Its SHA-256 checksum is
    `fb4a1b63b4655281a2b695cecc5a14833bd522eaf0a8b7a761279ca7f5d6945b`.

<a id="inspect-the-two-spectra"></a>

### Review the two lipids in the dashboard {#review-the-two-lipids}

1. In the main window’s **Feature lists** pane, right-click the list ending in **eics sm r
   deiso** and choose **Show lipid dashboard**.
2. In the table at the bottom of the dashboard, enter **4102** in the **ID** filter and
   select the row. **ID** identifies the feature in this list. Read the preferred annotation
   and its adduct in **Lipid annotation quality**, then check the highlighted peaks in
   **Matched lipid signals**.
3. Right-click the row and choose **Show → Matched lipid signals** to open the spectrum
   in a separate window. In the panel to the right of the spectrum, below **Lipid information**,
   **Raw data information → Matched Scan number** should show **5285**. The scan number identifies
   the spectrum in the RAW file. The plot labels show calculated *m/z* values, which can differ
   slightly from the measured values in the tables below.

[![Lipid dashboard with 4102 in the ID filter at the bottom, the TG quality card in the upper center and the three annotated fragment peaks at upper right.](nist-plasma-lipid-dashboard.png)](nist-plasma-lipid-dashboard.png)

With row 4102 selected, **Lipid annotation summary** still counts all 270 annotated rows.
In the quality card for the selected TG match, **Overall quality** is **68%** and the
**MS2 diagnostics** row shows **60% explained intensity**.

#### TG chain losses support a molecular-species annotation {#row-4102-identifies-three-fatty-acyl-chains}

Keep row **4102** selected (*m/z* **878.81614**, **28.820 min**) and return to the
**Matched lipid signals** window opened in step 3. In HCD scan **5285** at **28.864 min**, look
for three fragment ions from the ammonium adduct `[M+NH4]+`. Each fragment ion forms when the
precursor loses ammonia and one fatty acid. The mass lost identifies the carbon count and
number of double bonds in that chain.

| Measured fragment ion *m/z* | Fatty acid lost with ammonia |
| ---: | --- |
| 605.5516 | 16:0 |
| 577.5195 | 18:0 |
| 579.5343 | 18:1 |

[![Matched lipid signals for HCD scan 5285, zoomed in on the three peaks labeled with acyl chains 18:0, 18:1 and 16:0.](tg-chain-losses.png)](tg-chain-losses.png)

**Matched lipid signals** for scan **5285**, zoomed in on the chain-loss fragment ions. Click the
image to read the peak labels and scan number at full size.

For example, the fragment ion at *m/z* 579.5343 supports an 18-carbon fatty acid with one
double bond (18:1). Together, these losses support the triacylglycerol **TG 16:0_18:0_18:1** at
*molecular-species level*. The underscores leave the positions on glycerol unspecified.
The 18:1 loss also leaves the position of its double bond open. To compare with the authors’ result, open
[Kyle et al.’s supplementary Table S5](https://doi.org/10.6084/m9.figshare.12440351). Row 291 of
the `lipid_mz_rt_ions` sheet reports the same TG and three losses at 28.81 min.

#### PC precursor mass and headgroup fragments support the sum composition {#row-1992-supports-only-the-combined-chain-composition}

Return to the dashboard and replace **4102** with **1992** in the **ID** filter. Select
the feature at *m/z* **832.58110** and **20.693 min**. Open **Show → Matched lipid signals**
from the row and inspect HCD scan **3413** at **20.630 min**. The precursor is the sodium
adduct `[M+Na]+`. All three matched fragment ions reflect the phosphocholine headgroup.

| Measured fragment ion *m/z* | Assignment |
| ---: | --- |
| 146.9818 | Sodium-containing headgroup ion, C₂H₅O₄PNa⁺ |
| 649.5171 | Loss of phosphocholine (C₅H₁₄NO₄P) from the precursor |
| 773.5097 | Loss of trimethylamine (C₃H₉N) from the precursor |

[![Matched lipid signals for HCD scan 3413, showing the three labeled phosphocholine headgroup signals.](pc-headgroup-signals.png)](pc-headgroup-signals.png)

**Matched lipid signals** for scan **3413**. Click the image to read the peak labels and scan
number at full size. The header shows **78.3% explained intensity**. The dashboard reports
**Overall quality** separately.

The precursor mass alone does not settle the ion. The protonated `[M+H]+` ion of PC 40:7
(theoretical *m/z* 832.5851) is about 5 ppm from this feature, inside the batch's 0.005 Da MS1
window. The sodium-specific evidence supports `[M+Na]+` of PC 38:4: the sodium-containing ion at
*m/z* 146.9818, and the losses of trimethylamine (59 Da) and phosphocholine (183 Da) from the
precursor. The protonated phosphocholine ion at *m/z* 184.0733, which typically dominates
spectra of `[M+H]+` PCs, is not visible in this spectrum. An unlabeled peak near *m/z* 627.5 is
consistent with loss of sodium cholinephosphate (205 Da, theoretical *m/z* 627.5347).

Together, these support **PC 38:4** at *species level*. Its two chains contain 38 carbons and
four double bonds in total. Several chain pairs fit that sum, for example 18:0 + 20:4,
18:1 + 20:3 or 16:0 + 22:4. A weak peak at *m/z* 526.3277 is compatible with loss of a 20:3
fatty acid, but the complementary 18:1 fragment ions are absent.
Keep the summed label. This PC scores **74% overall quality**, higher than the TG at
**68%**. The matched ions determine which chain details you can report.

To extend the review to other rows, return to the lipid dashboard and clear the table’s
**ID** filter. Click a lipid class in **Lipid annotation summary**, then click a point in the
**Kendrick mass plot** to select its row and inspect its spectrum. Follow the
[dashboard review workflow](../../visualization_modules/lipid_annotation_qc_dashboard/lipid_annotation_qc_dashboard.md#typical-review-workflow)
to assess outliers, compare candidates and decide whether to edit an annotation.

## Start from a processed feature list {#start-from-a-feature-list}

If your feature list already contains lipid matches, right-click it under **Feature lists** and
choose **Show lipid dashboard**. Select the row you want to review. Read its proposed name and
adduct in **Lipid annotation quality**, then check the highlighted ions in **Matched lipid signals**.
Use the [two annotated plasma spectra](#review-the-two-lipids) to recognize the difference
between chain and headgroup evidence.

If the list has associated MS/MS spectra and you still need lipid names, open **Feature list
methods → Annotation → Search spectra → Lipid Annotation**. Select the list, choose the
classes and adducts relevant to your sample and enable the fragment search. The
[Lipid Annotation setup](../../module_docs/id_lipid_annotation/lipid-annotation.md#configure-a-search)
shows where to set the tolerances and require fragment evidence. When the search finishes,
open the Lipid dashboard for the resulting list.

## Using your own data

The plasma batch processes one positive-mode DDA injection. For another acquisition, use
your instrument’s [supported file format or conversion route](../../data_conversion.md) and
build the method for your data. Feature detection, lipid annotation and fragment review
carry over between vendors. How you associate fragments with a feature depends on the
acquisition method.

Start with a representative study sample or a pooled quality-control (QC) injection acquired
with your LC method. One injection is enough to follow a peak into the feature table and
inspect its MS/MS spectrum. To check how well the same peak aligns across injections,
include a second sample or QC with peaks in common. If you want to compare alternative
processing settings, [use Optimize with at least three comparable injections](#estimate-the-peak-detection-settings).

### Choose the workflow for your acquisition {#choose-how-to-obtain-a-spectrum-for-each-feature}

<a id="build-a-batch-for-your-lc-dda-study"></a>

The acquisition method determines how mzmine associates fragments with a feature. Check the
instrument method for data-dependent acquisition (DDA) or data-independent acquisition (DIA).
Use that information with mzassist or in **mzwizard → Processing wizard**. mzmine labels fragment
spectra **MS2** in these controls.

- **LC-DDA.** Choose **Workflow → DDA**. In DDA, the instrument selects a precursor for each
  MS/MS scan. mzmine pairs the acquired scans to chromatographic peaks using precursor
  *m/z* and retention time. The [scan pairing reference](../../module_docs/featdet_ms2_scan_pairing/ms2_scan_pairing.md)
  explains the pairing settings.
- **LC-DIA.** Choose **Workflow → DIA** for HPLC, UHPLC or HILIC. In windowed DIA or
  all-ion fragmentation, several precursors can contribute fragments to one scan. mzmine
  compares precursor and fragment chromatograms to build a pseudo MS/MS spectrum for each
  feature. For windowed DIA, confirm that import preserves the isolation windows as well as
  the MS1 and MS/MS scans. See [DIA pseudo MS2 builder](../../module_docs/filter_diams2/dia_pseudo_ms2_builder.md)
  for spectrum construction.
- **LC with ion mobility.** Choose DDA or DIA according to how the fragments were acquired
  and select the matching **Ion mobility** preset. Import must retain the mobility dimension
  so you can check fragment assignments in the precursor’s retention time and mobility ranges.
  Follow the [LC ion mobility workflow](../imsworkflow/ion-mobility-data-processing-workflow.md).

For one of these LC methods, [configure the wizard with mzassist](#set-up-with-mzassist) or
[set it up yourself](#build-an-lc-batch). For infusion, imaging, targeted MRM or MS1-only data,
see [other acquisition types](#other-acquisition-types).

### Set up the analysis with mzassist {#set-up-with-mzassist}

<a id="estimate-lc-settings-with-mzassist"></a>

[Connect mzassist to mzmine](../../pro/mzassist-setup.md) and tell the assistant what you
acquired and what you want to learn. Ask it to import the test files, then select them
yourself in mzmine’s file chooser. If the files are already loaded, ask it to use them. Here is a
request for a positive-mode DDA study.

> I want to know which lipids I can annotate in these positive-mode LC-DDA files and which
> individual chains the fragments support. Configure the processing wizard for this acquisition,
> enable lipid annotation, and estimate peak-detection settings from the selected samples.
> Show me the batch before running it. Help me check a peak and its matched fragments afterward.

mzassist can set the chromatography, instrument, ion mobility and acquisition presets, apply
wizard settings such as **Annotate lipids**, and show the resulting batch. For DIA, it can
also set the minimum correlation and number of points used to associate fragments with a
precursor. If the first method splits a peak or aligns repeat injections poorly, mzassist can
[optimize selected settings and compare the trial results](#estimate-the-peak-detection-settings).
It can also run the reviewed batch and open the resulting feature table. To change lipid-specific
controls such as chain ranges or adduct exclusions, ask mzassist to open the batch, then
edit **Lipid Annotation → Setup** in mzmine. The
[mzassist method guide](../../pro/mzassist-methods.md) covers reviewing, editing and running a method.

### Set up the analysis in mzwizard {#build-an-lc-batch}

1. [Install mzmine and sign in](../../getting_started.md). Open **mzwizard → Processing wizard**.
   In **Data**, select the study injections you chose for the test. Use the supported native
   file or acquisition directory for your instrument. If you need to convert to mzML, retain
   MS1 and MS/MS scans, precursor information and retention times. Check the [file format
   and conversion options](../../data_conversion.md).
2. Select your **Sample introduction** and **Mass spectrometer** presets. Set **Ion mode**
   to the polarity you want to analyze. Prepare separate positive and negative runs for a
   polarity-switching file. Leave **Ion mobility** off unless your acquisition measured it.
3. Choose **Workflow → DDA** or **Workflow → DIA** and enable
   [**Annotation → Annotate lipids**](../../wizard.md#annotate-lipids). For DIA, the
   [**DIA pseudo MS2 algorithm**](../../wizard.md#dia) defaults to **Auto**. Choose
   **RT correlation** to set the minimum correlation and number of correlated points yourself.
4. Click **Create batch** and review the **Lipid Annotation** step. The wizard starts with all
   lipid classes selected and chains of 4 to 26 carbons. The plasma batch is narrower, with
   10 classes and 12 to 26 carbons per chain. Reduce the classes and chain range to those
   plausible in your samples, as described in [Check the processing settings](#follow-a-feature-through-the-batch).

### When should I use Estimate or Optimize? {#estimate-the-peak-detection-settings}

Use **Estimate** for a starting method. From one LC file it can estimate quantities such as
peak width, minimum consecutive scans, minimum feature height and scan-to-scan *m/z* tolerance.
With the absolute-intensity detector, it estimates MS1 noise from the intensities at which
isotope signals fade into noise in that file.
With features shared by at least two files it can also estimate sample-to-sample *m/z* and
retention-time tolerances. Click **Estimate** in the wizard or ask mzassist to run it and
show which values changed. The wizard derives starting MS2 settings from MS1. Check that the
MS2 noise threshold retains weak diagnostic ions and that the fragment tolerance covers their
measured mass errors. The [estimation reference](../../module_docs/wizard_optimizer/wizard_estimate.md#estimated-parameters)
explains how the values are obtained.

Use **Optimize** when you have a specific processing problem and at least three comparable
LC files. For example, if a QC peak shifts in retention time and falls into different rows
across injections, ask mzassist to compare retention-time alignment settings or select
**Inter sample RT tolerance** under **Optimize** in the wizard.
The optimizer starts from a data-based estimate and runs trials with different settings.
Its default score rewards consistent isotope ratios across injections. Repeat injections
of a pooled QC work well for this comparison. You can also use similar study samples
acquired with the same method. Apply a candidate and check that the peak now aligns in
the lipidomics batch. The trials skip lipid annotation. Check the fragments in the
completed test run to assess the lipid assignment. The
[optimizer guide](../../module_docs/wizard_optimizer/wizard_optimize.md#parameters-to-optimize)
lists the settings and scoring options.

**Where does a blank fit?** A blank lets you check whether a peak also occurs in the
background. Both Estimate and Optimize can run on study samples alone. The wizard
[chooses files for tuning by filename](../../module_docs/wizard_optimizer/wizard_estimate.md#representative-files).
For example, with two sample injections and one blank selected, it uses all three.
In that case, estimate settings on the two samples, then include the blank when you
process them together. With three QC injections recognized by filename and a blank,
the wizard uses the three QCs for tuning.

Estimate or optimize before making custom batch edits. Estimation replaces the selected
files’ MS1 mass lists, and applying either the estimates or an optimizer candidate resets
the wizard’s **Customization** step.

### Check the processing settings {#follow-a-feature-through-the-batch}

Review the batch preview with mzassist, or click **Create batch** in mzwizard. To change
a step with mzassist, ask it to open the batch in mzmine. Select the step and click **Setup**.
Under **Import MS data**, confirm that the batch includes the test injections and any blank
you want to use for the background comparison.

If you loaded the plasma batch as a starting point, check **Import MS data → Advanced import
→ Scan filters**. Its `FTMS*` filter keeps the high-resolution scans in the example. Clear
**Scan definition** to include other scan descriptions and check the polarity and MS levels
you intend to process. Choose noise levels, peak widths and mass tolerances from your own data.

Use the table to choose the starting settings and to find the step to revisit if a peak or
fragment is lost in the test run.

| Batch step | What to check on your test files |
| --- | --- |
| **Import MS data → Advanced import** | Check scan levels and polarity. Set MS1 and MS2 noise separately so weak reproducible peaks and diagnostic fragments survive mass detection. In the [raw data overview](../../visualization_modules/raw_data_overview/raw_data_overview.md), inspect the spectrum and enable **Show mass list** to see which ions survived. |
| **Chromatogram builder**, **Smoothing**, and **Local minimum feature resolver** | Open extracted-ion chromatograms of standards or representative peaks. Make sure a narrow peak has enough scans to meet the minimum scan count. Check that the *m/z* window covers the measured drift and that smoothing preserves separate peak apices. |
| **MS/MS scan pairing** for DDA | Compare the recorded precursor *m/z* with the feature *m/z* to check the pairing tolerance. **Use feature edges** limits pairing to scans acquired within the peak boundaries. Inspect the isolation window for nearby precursors that could contribute fragments. |
| **DIA pseudo MS2 builder** for DIA | Check which [algorithm](../../module_docs/filter_diams2/dia_pseudo_ms2_builder.md#algorithm) applies to your data. For **RT correlation**, compare the minimum points with the number of scans that sampled the window across a typical peak. Use a standard or familiar lipid to check that the correlation threshold retains diagnostic fragments that follow the precursor peak and excludes traces that peak elsewhere. |
| **Lipid Annotation** | Choose the separation under **Lipid analysis type**, such as reversed phase or HILIC. Select **Lipid classes** and click **Show** beside **Side chain parameters** to set chain lengths and double bond equivalents. Use **Advanced → Ions to ignore** to exclude adducts incompatible with your polarity and mobile-phase additives. Every checked ion type is excluded. Wizard-built batches save every ion type as checked, so clear the list before you enable **Advanced**, then check only the adducts to exclude. |
| **Lipid Annotation → Search for lipid class specific fragments in MS/MS spectra** | Enable the search and click **Show** to configure the fragment tolerance and which spectra to search. Leave **Keep unconfirmed annotations** off for assignments that require fragment evidence. Set MS1 and MS2 tolerances from mass errors measured at each level. See the [Lipid Annotation settings reference](../../module_docs/id_lipid_annotation/lipid-annotation.md#configure-a-search) for the search options. |

### Run the test files and inspect the result {#check-a-pilot-before-processing-the-full-study}

When the batch contains your test files and lipid settings, ask mzassist to run the reviewed
method. If you have the queue open in **Batch mode**, click **Save** to keep that version as a
`.mzbatch` file and **OK** to run it. When processing finishes, open the resulting list in **Feature lists**
or ask mzassist to open it and help you inspect a row.

#### Verify a lipid annotation

1. **Find the peak.** Pick a standard or familiar lipid with an expected precursor *m/z* and retention time.
   If you have no standard, choose an annotated row with a clear peak and use its *m/z* and
   retention time to locate the signal in the raw data.
   In **MS data files**, double-click the raw file to open **Raw data overview**. Select
   **Show XIC** and enter a mass range around the expected *m/z* to display its extracted-ion
   chromatogram. Find the peak at the expected retention time, then look for the corresponding
   *m/z* and retention time in the feature list.
   If the raw peak is missing from the list, use the
   [workflow optimization guide](../optimization/workflow_optimization.md#determine-which-step-to-optimize)
   to find where it disappears.
2. **Check which fragments belong to it.** For DDA, right-click the row and choose
   **Show → Most intense MS/MS** to see whether it has a paired scan. Compare the scan time
   with the feature’s peak boundaries and check the isolation window for nearby precursors.
   If the row has no paired scan, check whether the instrument fragmented that precursor
   during the peak before changing the pairing settings.
   For DIA, right-click the row and choose **Show → Show Pseudo Spectrum** to compare each
   diagnostic fragment trace with the precursor peak. Co-eluting lipids can contribute
   fragments to the same window. See the [DIA spectrum view](../../module_docs/filter_diams2/dia_pseudo_ms2_builder.md#visualization)
   for details.
3. **Choose the structural detail you can report.** If the row has a lipid annotation, right-click the list in **Feature lists** and choose
   **Show lipid dashboard**. Select the row in the table and read the annotation and adduct in
   **Lipid annotation quality**. In **Matched lipid signals**, check whether the highlighted
   peaks establish the class or also support individual chains. For a row with an assigned
   spectrum but no lipid name, check the candidate classes and adducts, then use the
   [cutoff example](#few-lipid-annotations) to see how score filtering affects retained results.
   To review more rows, follow the [dashboard review workflow](../../visualization_modules/lipid_annotation_qc_dashboard/lipid_annotation_qc_dashboard.md#typical-review-workflow).

#### Decide whether to use the method on more files {#run-the-full-study}

With repeat injections, inspect the chromatograms for the same lipid. Its measured peaks
should fall in the same aligned row. If you included a blank, compare its signal at that
*m/z* and retention time with the sample signal before attributing the peak to your sample.
If processing splits a peak, pairs the wrong spectrum or filters out a fragment visible in
the raw spectrum, adjust the relevant step and rerun the same files to see whether it fixes
that problem. For an alignment problem, use the measured differences between injections
to check the [alignment tolerances](../lcmsworkflow/lcms-workflow.md#feature-alignment).

Once the settings preserve the peaks and fragment evidence you inspected, save the
[batch that produced the result](../batch_processing/batch-processing.md#recreating-a-batch-from-processed-results).
For a single file, continue reviewing lipids in that table. For a larger study acquired with
the same method, ask mzassist to use the verified settings with the complete set of files and
show you the batch. To reuse the saved batch yourself, open **Project → Batch mode**, load it
and select the complete set in **Import MS data → Setup**. Include the test injections when
aligning the study together. Check the files, alignment step and lipid settings, run the
batch, and locate the checked feature in the resulting table. Repeat the small test when
the acquisition method changes.

??? example "Why run each polarity separately?"

    The **Chromatogram builder** builds features from MS1 scans of the polarity selected in
    its scan filter. The plasma batch selects positive scans, so a negative-mode feature list
    needs a second run. **Lipid Annotation** only matches each row to candidate ions of the
    row's polarity. Positive and negative ions form different adducts, are checked against
    different fragmentation rules, and depend on different mobile-phase additives. A separate
    run per polarity lets you set **Advanced → Ions to ignore** for that polarity, for example
    to keep either formate or acetate adducts in negative mode, and review each list on its own.

    We also ran the plasma batch settings on a polarity-switching Q Exactive HF file.
    To repeat the test, find `raw/Lipidomics/1-1.raw` in the
    [MassIVE MSV000084187 file list](https://massive.ucsd.edu/ProteoSAFe/dataset_files.jsp?task=4e56eb11276f4e9b9a80552b50b5c986).
    All 7,465 scans passed the `FTMS*` import filter, including 627 MS1 surveys of each polarity.
    With the builder set to positive, mzmine returned 255 rows with positive-ion lipid matches.
    A separate run selecting negative polarity at import and in the builder returned
    93 rows with negative-ion matches. That negative run excluded no ion types, so formate and
    acetate adducts were both searched. Because they differ by CH₂, the same mass difference as one
    chain carbon, the [Lipid Annotation page](../../module_docs/id_lipid_annotation/lipid-annotation.md#ions-to-ignore)
    warns that this combination can produce false positives. Treat the 93 rows as unreviewed
    candidates, and check the adducts and spectra for each run before reporting them.

### Other acquisition types

- **Direct infusion or flow injection with DDA.** Select **Direct** or **Flow inject** under
  **Sample introduction**, choose **Workflow → DDA** and enable **Annotation → Annotate lipids**. The
  lipid analysis type is **Direct infusion**. Check the precursor, adduct and diagnostic
  fragments. These data have no chromatographic elution order for the dashboard to score.
- **Imaging.** Follow the [imaging workflow](../imagingworkflow/imaging-workflow.md) to build
  features. The imaging wizard starts with a mass-only lipid search. If MS/MS spectra have
  been assigned to image features, enable the fragment search in **Lipid Annotation** to
  review that evidence.
- **Targeted MRM.** Follow the [MRM workflow](../mrmworkflow/mrm-workflow.md) to group the
  acquired precursor–product transitions and select quantifiers. A headgroup transition may
  be shared by several chain compositions. Interpret the transitions acquired for the target.
- **MS1-only features.** A [mass-only lipid search](../../module_docs/id_lipid_annotation/lipid-annotation.md#configure-a-search)
  can return unconfirmed candidates. Report them as such. Resolving individual chains from
  fragment ions requires an MS/MS measurement.

## Why did I get fewer lipid annotations than I expected? {#few-lipid-annotations}

In the plasma example, lowering **Minimum overall quality score** from **60% to 50%**
increased the number of features with a lipid annotation from **270 to 313**. Both runs
detected the same **2,836 features**, and the same **1,100** had assigned MS/MS spectra.
The cutoff determines which candidate annotations mzmine keeps. To choose a cutoff for
your data, inspect the fragment evidence for candidates that appear when you lower it.

??? example "Reproduce the cutoff test in mzmine 4.11"

    Run the [plasma example](#get-the-raw-file-and-batch) at 60%. In a fresh project, load
    the same batch and select the same RAW file. In **Lipid Annotation → Setup**, change
    **Minimum overall quality score [%]** to **50%**. Keep the fragment search enabled and
    **Keep unconfirmed annotations** off. Run the batch. Open the dashboard for each result
    using the [dashboard steps](#review-the-two-lipids) and compare the totals under
    **Summary filters → Count mode → Rows**.

    Row **4272** (*m/z* 958.87890, 29.633 min) is present in both feature lists. Its proposed
    `TG 18:1_18:2_22:0` scores **57%**, so the lipid name appears only in the 50% result.
    Enter **4272** in the dashboard’s **ID** filter. Right-click that row and choose
    **Show → Matched lipid signals** to inspect the three chain losses in HCD scan **5442**.

When comparing counts across programs, check whether both require MS/MS evidence and
report lipids at the same structural level.

If expected chromatographic peaks are missing from the feature table itself, use the
[workflow optimization guide](../optimization/workflow_optimization.md#determine-which-step-to-optimize)
to find the processing step where they disappear.

## Inspect the settings used in the example

In **Project → Batch mode**, select a step and click **Setup**. The import filter keeps
668 survey scans and 2,672 HCD scans, leaving out 2,672 lower-resolution CID scans. Check
the scan definitions and analyzers in your own file before applying any scan filter.

| Batch step | Setting in the plasma batch |
| --- | --- |
| **Import MS data → Advanced import** | Under **Scan filters**, **Scan definition** is `FTMS*`. **MS1 detector** and **MS2 detector** both use **Auto**, with noise levels of 2,000 and 100 respectively. |
| **Chromatogram builder** and **Smoothing** | Select positive MS1. Require 3 consecutive scans at 5,000 intensity and a peak height of 30,000. The scan-to-scan tolerance is 0.003 Da or 7 ppm. Smooth with a 5-scan Savitzky–Golay window. |
| **Local minimum feature resolver → MS/MS scan pairing** | Resolve peaks with at least 3 scans and a height of 30,000. Pair within the feature edges using a precursor tolerance of 0.01 Da or 10 ppm. |
| **¹³C isotope filter** and **Isotopic peaks finder** | Keep **Never remove feature with MS2** enabled. The finder records the isotope envelope on the retained feature. |
| **Lipid Annotation** | Choose **LC-MS (reversed phase)**. The batch searches 10 lipid classes, with 12–26 carbons and 0–6 double bond equivalents per chain. Odd chains are allowed. |
| **Lipid Annotation → Search for lipid class specific fragments in MS/MS spectra** | Enable the search. Select **Input scans → All scans** and leave **Keep unconfirmed annotations** off. Use 0.005 Da or 5 ppm for MS1, 0.005 Da or 10 ppm for MS/MS, and a minimum overall quality score of 60%. |

[![Lipid Annotation setup showing TG and PC subclasses, the precursor tolerance and the enabled MS/MS search.](nist-plasma-lipid-settings.png)](nist-plasma-lipid-settings.png)

In **Project → Batch mode**, select **Lipid Annotation** and choose **Setup** to open this dialog.
Check that **TG Triacylglycerols** and **PC Diacylglycerophosphocholines** are selected, the MS1
tolerance is **0.005 Da or 5 ppm**, and the MS/MS fragment search is enabled. Expand the list below
to see all ten selected classes.

??? note "Which ten lipid classes are selected?"
    The batch includes DG, TG, diacyl PC, alkylacyl PC, LPC, PE, LPE, ceramides
    (N-acylsphingosines and N-acylsphinganines), sphingomyelins and cholesterol esters.
    For the two examples, the relevant selections are **TG Triacylglycerols** and
    **PC Diacylglycerophosphocholines**. See the [Lipid Annotation setup](../../module_docs/id_lipid_annotation/lipid-annotation.md#configure-a-search)
    for class selection, adduct exclusions and the settings that control which matches are retained.
