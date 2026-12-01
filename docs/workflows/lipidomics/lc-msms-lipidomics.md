---
title: LC-MS/MS lipidomics workflow for lipid annotation
description: Annotate lipids in LC-MS/MS data with mzmine. Review the fragment evidence for individual fatty acyl chains or sum composition using a worked Thermo RAW example.
---

# Analyze LC-MS/MS lipidomics data in mzmine

Which lipids can you annotate in your LC-MS/MS data, and how much of each structure can you
report? mzmine detects chromatographic peaks and lists each feature by *m/z* and retention
time (RT). Its built-in **Lipid Annotation** module proposes lipid names from the precursor
mass and checks the associated MS/MS spectra for fragments expected for each lipid class and
adduct. You can use these rules without supplying a spectral library.

In the worked plasma example, three fatty acid losses support the individual chains of the
triacylglycerol [TG 16:0_18:0_18:1](#row-4102-identifies-three-fatty-acyl-chains).
For the phosphatidylcholine [PC 38:4](#row-1992-supports-only-the-combined-chain-composition),
the precursor mass and headgroup fragments support only the combined composition of its two chains.

For your own files, [choose the workflow for your acquisition](#using-your-own-data).
To reproduce the two annotations, [run the Thermo RAW example](#get-the-raw-file-and-batch)
with the supplied batch.

## Download the Thermo RAW file and run the example {#get-the-raw-file-and-batch}

[Install the mzmine desktop application](../../getting_started.md#install-update) and
[sign in from **Users → User Management**](../../getting_started.md#sign-in-sign-up).
mzmine 4.11 reads Thermo `.raw` files directly on Windows, Linux and macOS.

1. Download the [NIST plasma RAW file (44.8 MB)](https://massive.ucsd.edu/ProteoSAFe/DownloadResultFile?file=f.MSV000085508/raw/Raw_Spectrum_Files/Reference_pop_plasma_lipid/UDN_BG_B_P_QC-NIST_L_002_POS_22Sep16_Lola-WCSH8005.raw&forceDownload=true)
   and the [processing batch (.mzbatch)](nist-plasma-hcd-4.11.mzbatch). The RAW file contains
   the spectra. The batch stores the seven processing steps and their settings for this single
   positive-mode injection.
2. Open **Project → Batch mode**. Starting with an empty queue, click **Load** and select
   `nist-plasma-hcd-4.11.mzbatch`. In **Add Batch Steps**, choose **Replace**. The queue now
   shows the seven steps in the order mzmine will run them.
3. Select **Import MS data**, the first step, and click **Setup**. Next to **File names**,
   click **Select files** and choose the downloaded `.raw` file. Click **OK** to return to the
   queue. Click **OK** in the batch window to start processing.
4. Follow progress in the task overview. When processing finishes, open the **Feature lists**
   tab on the left and look for the list ending in **eics sm r deiso**. In mzmine 4.11.0
   on macOS 27.0.1 (Apple Silicon), it contained **2,836 feature rows**, of which **270** had
   lipid annotations. [Open the Lipid dashboard and inspect the two results](#review-the-two-lipids).

The file is a NIST SRM 1950 plasma quality-control injection available under CC0 in
[MassIVE deposit MSV000085508](https://doi.org/10.25345/C5P11F). The RAW header identifies
a Thermo Scientific Orbitrap Velos Pro. After reversed-phase LC with positive electrospray
ionization, the instrument used data-dependent acquisition (DDA) to select four precursors per
survey scan. Each precursor underwent higher-energy collisional dissociation (HCD, normalized
collision energy 30) and ion-trap collision-induced dissociation (CID, 35). Kyle and colleagues
describe the full acquisition in the [dataset paper](https://doi.org/10.1038/s41597-021-00894-y).

??? note "Verify the input file"
    The RAW is 44,805,896 bytes. Its SHA-256 checksum is
    `fb4a1b63b4655281a2b695cecc5a14833bd522eaf0a8b7a761279ca7f5d6945b`.

**Importing your own files.** The example’s `FTMS*` filter keeps only scans whose description
starts with `FTMS`. Another Thermo method can use different analyzers, so check which survey
and fragment scans it would retain. For another vendor, clear this filter and select the
supported native file or acquisition directory. [Check supported formats and conversion
options](../../data_conversion.md) for your instrument. If conversion is needed, use mzML with
MS1 and MS/MS scans, precursor information and retention times intact.

<a id="inspect-the-two-spectra"></a>

## Review the two lipids in the dashboard {#review-the-two-lipids}

Start with the feature list from the [NIST plasma batch](#get-the-raw-file-and-batch).
The **ID** is the feature’s identifier in that list. The scan number identifies an individual
spectrum in the RAW file.

1. In the main window’s **Feature lists** pane, right-click the list ending in **eics sm r
   deiso** and choose **Show lipid dashboard**. The table at the bottom controls which feature
   is shown in the panels above it.
2. Enter **4102** in the table’s **ID** filter and click the row. Read the candidate and adduct
   in **Lipid annotation quality**, then inspect the highlighted peaks in **Matched lipid
   signals**. The dashboard shows the preferred lipid match. If the row has competing
   candidates, compare their quality cards.
3. To verify the source scan or view the spectrum for another candidate, right-click the table
   row and choose **Show → Matched lipid signals**. Check **Raw data information → Matched Scan
   number**. The plot labels use calculated fragment masses. The tables below give the
   measured values, so expect a small mass difference.
4. Return to the dashboard, replace **4102** with **1992** in the **ID** filter and select that
   row. Compare what the fragments establish in each case. Use the **Isotope pattern** and
   **Retention time analysis** panels to check whether the proposed precursor and elution
   behavior are plausible. The chain assignments come from the fragment spectra.

[![Lipid dashboard with 4102 in the ID filter at the bottom, the TG quality card in the upper center and the three annotated fragment peaks at upper right.](nist-plasma-lipid-dashboard.png)](nist-plasma-lipid-dashboard.png)

With row 4102 selected, the summary still counts 270 annotated rows across the list. The
**68% Overall quality** and **60% explained intensity** in the quality card refer to this TG
match. Click the image to see the card and peak labels at full size.

### TG chain losses support a molecular-species annotation {#row-4102-identifies-three-fatty-acyl-chains}

In the NIST plasma run, three fragment ions support reporting the triacylglycerol
**TG 16:0_18:0_18:1** at *molecular-species level*. Each ion forms when the ammonium
adduct loses ammonia and one fatty acid. The mass lost identifies the carbon count and
number of double bonds in that chain.

In the [Lipid dashboard](#review-the-two-lipids), enter **4102** in the table’s **ID**
filter. Select the feature at **m/z 878.81614** and **28.820 min**. Right-click the row and
choose **Show → Matched lipid signals** to inspect HCD scan **5285** at **28.864 min**.
For the precursor `[M+NH4]+`, look for these products.

| Measured product *m/z* | Fatty acid lost with ammonia |
| ---: | --- |
| 605.5516 | 16:0 |
| 577.5195 | 18:0 |
| 579.5343 | 18:1 |

![HCD scan 5285, enlarged around the three chain-loss peaks at m/z 577.5195, 579.5343 and 605.5516.](tg-chain-losses.png)

For example, the product at *m/z* 579.5343 supports an 18-carbon fatty acid with one
double bond (18:1). Together, the three chains sum to TG 52:1. The underscores in
`TG 16:0_18:0_18:1` leave their positions on glycerol unspecified. The 18:1 loss also leaves the
position of its double bond open. To compare with the authors’ result, open
[Kyle et al.’s supplementary Table S5](https://doi.org/10.6084/m9.figshare.12440351). Row 291 of
the `lipid_mz_rt_ions` sheet reports the same TG and three losses at 28.81 min.

### PC precursor mass and headgroup fragments support the sum composition {#row-1992-supports-only-the-combined-chain-composition}

In the NIST plasma run, the sodiated precursor mass and three headgroup-related fragments
support reporting the phosphatidylcholine **PC 38:4** at *species level*. Its two fatty acyl
chains contain 38 carbons and four double bonds in total. The matched fragments carry no
information about how those carbons and double bonds are divided between the chains.

In the [Lipid dashboard](#review-the-two-lipids), enter **1992** in the table’s **ID**
filter. Select the feature at **m/z 832.58110** and **20.693 min**. The quality card gives
the `[M+Na]+` match **74% overall quality**. Right-click the row and choose **Show → Matched
lipid signals** to inspect the three products in HCD scan **3413** at **20.630 min**.

| Measured product *m/z* | Assignment |
| ---: | --- |
| 146.9818 | Sodium-containing headgroup ion, C₂H₅O₄PNa⁺ |
| 649.5171 | Loss of phosphocholine (C₅H₁₄NO₄P) from the precursor |
| 773.5097 | Loss of trimethylamine (C₃H₉N) from the precursor |

![HCD scan 3413 showing the three matched phosphocholine headgroup signals.](pc-headgroup-signals.png)

Both 18:0 + 20:4 and 18:1 + 20:3 fit the sum PC 38:4. A weak peak at *m/z* 526.3277
is compatible with loss of a 20:3 fatty acid, but the complementary 18:1 products are absent.
Keep the summed label when reporting this feature.

To extend the review to other rows, clear the table’s **ID** filter. Click a lipid class in
**Lipid annotation summary**, then click a point in the **Kendrick mass plot** to select its
row and inspect its spectrum. Follow the [dashboard review workflow](../../visualization_modules/lipid_annotation_qc_dashboard/lipid_annotation_qc_dashboard.md#typical-review-workflow)
to assess outliers, compare candidates and decide whether to edit an annotation.

## Choose the processing settings {#follow-a-feature-through-the-batch}

In **Project → Batch mode**, select a step and click **Setup** to inspect its settings.
The plasma batch already contains the values in the middle column. For your own LC run, you can
[ask mzassist to estimate the feature-detection settings](#estimate-lc-settings-with-mzassist).
The right column shows how to check them and how to choose the lipid-specific settings.

| Where to set it | Setting in the plasma batch | What to check in your data |
| --- | --- | --- |
| **Import MS data → Advanced import** | Under **Scan filters**, **Scan definition** is `FTMS*`. **MS1 detector** and **MS2 detector** both use **Auto**, with noise levels of 2,000 and 100 respectively. | Inspect scan definitions, MS levels, polarities and fragment analyzers. This filter keeps 668 survey scans and 2,672 HCD scans here, excluding 2,672 lower-resolution CID scans. Inspect background and weak diagnostic peaks separately in MS1 and MS/MS before choosing noise levels. |
| **Chromatogram builder** and **Smoothing** | Select positive MS1. Require 3 consecutive scans at 5,000 intensity and a peak height of 30,000. The scan-to-scan tolerance is 0.003 Da or 7 ppm. Smooth with a 5-scan Savitzky–Golay window. | Inspect extracted-ion chromatograms of standards or representative sample peaks. Count scans across a narrow peak and check its mass drift. Choose thresholds that retain weak reproducible peaks. Use a smoothing window that preserves neighboring peak apices. |
| **Local minimum feature resolver → MS/MS scan pairing** | Resolve peaks with at least 3 scans and a height of 30,000. Pair within the feature edges using a precursor tolerance of 0.01 Da or 10 ppm. | Compare the precursor and scan time with the chromatographic peak. If a known lipid loses its spectrum here, inspect the peak boundaries and precursor offset. Widening the window can also admit spectra from adjacent peaks. |
| **¹³C isotope filter** and **Isotopic peaks finder** | Keep **Never remove feature with MS2** enabled. The finder records the isotope envelope on the retained feature. | Check that the monoisotopic peak and its heavier isotope peaks appear at the same RT. Their spacing and intensities give the dashboard an independent check on the precursor assignment. |
| **Lipid Annotation** | Choose **LC-MS (reversed phase)**. The batch searches 10 lipid classes, with 12–26 carbons and 0–6 double bond equivalents per chain. Odd chains are allowed. | Select backbones expected in your sample and a range that includes your standards. Choose **LC-MS (HILIC)** for a HILIC separation. Under **Advanced → Ions to ignore**, exclude adducts incompatible with your mobile-phase additives. |
| **Lipid Annotation → Search for lipid class specific fragments in MS/MS spectra** | Enable the search. Select **Input scans → All scans** and leave **Keep unconfirmed annotations** off. Use 0.005 Da or 5 ppm for MS1, 0.005 Da or 10 ppm for MS/MS, and a minimum overall quality score of 60%. | Set precursor and fragment tolerances independently from measured mass errors. mzmine uses the larger of the absolute and ppm windows at each mass. Searching individual scans lets you trace a match back to its collision energy and scan number. |

In **Lipid Annotation → Setup**, expand **Triradylglycerols** and **Phosphatidylcholine**
to see the subclasses used for the two examples. Click **Show** next to **Side chain
parameters** to set chain lengths and double bond equivalents. Click **Show** next to the
enabled MS/MS search to set the fragment tolerance and select the spectra to search.

[![Lipid Annotation setup showing TG and PC subclasses, the precursor tolerance and the enabled MS/MS search.](nist-plasma-lipid-settings.png)](nist-plasma-lipid-settings.png)

??? note "Which ten lipid classes are selected?"
    The batch includes DG, TG, diacyl PC, alkylacyl PC, LPC, PE, LPE, ceramides
    (N-acylsphingosines and N-acylsphinganines), sphingomyelins and cholesterol esters.
    For the two examples, the relevant selections are **TG Triacylglycerols** and
    **PC Diacylglycerophosphocholines**. See the [Lipid Annotation setup](../../module_docs/id_lipid_annotation/lipid-annotation.md#configure-a-search)
    for class selection, adduct exclusions and the settings that control which matches are retained.

### Estimate LC settings with mzassist

[Set up mzassist](../../pro/mzassist-setup.md) to connect a desktop AI assistant to mzmine.
Select your files in **mzwizard → Processing wizard → Data**, then ask the connected
assistant to run the estimate.

> Estimate feature-detection settings for my LC lipidomics files. Show the before-and-after
> values, how many files contributed, and which values came from a rule. Stop before batch processing.

mzassist runs mzmine’s native estimator and reports the changes it applied to the wizard.
From MS1 isotope traces, mzmine can estimate peak width (full width at half maximum, FWHM), minimum
consecutive scans, minimum feature height and MS1 scan-to-scan *m/z* tolerance. With features
matched across at least two files, it can also estimate alignment tolerances for *m/z* and RT.
Run estimation before customizing the batch. It replaces the selected files’ MS1 mass lists
and resets the wizard’s **Customization** step. The [estimation reference](../../module_docs/wizard_optimizer/wizard_estimate.md#estimated-parameters)
explains how mzmine chooses files and calculates each value.

**Check the fragment settings separately.** In absolute-intensity mode, mzmine estimates
MS1 noise from isotope traces. In factor-of-lowest-signal mode, it starts with a factor of 5.
The MS2 noise setting is the MS1 value divided by 2.5 in either mode. The wizard also copies
the scan-to-scan *m/z* tolerance into the lipid fragment search. Inspect a weak diagnostic
ion and the mass errors of known fragments to check both settings on your instrument.
Choose lipid classes, chain ranges, adduct exclusions and the minimum quality score in
**Lipid Annotation → Setup**. To see the assistant’s estimation step in context, follow the
[first analysis with mzassist](../../pro/mzassist-first-analysis.md#prepare-a-simple-method).

## Using your own data

For your own LC files, start in **mzwizard → Processing wizard**. Choose the **Workflow**
preset according to how your instrument acquired fragment spectra (labeled MS2 in mzmine).
If you only know the file format, check the acquisition method or ask the facility which
mode it used. The same instrument can collect both DDA and DIA data.
With data-dependent acquisition (DDA), the instrument selected a precursor for each MS/MS scan.
With data-independent acquisition (DIA), several precursors can contribute fragments to the
same isolation window, so mzmine first reconstructs a spectrum for each feature. In both cases,
**Lipid Annotation** searches the fragment spectra assigned to the feature.
For infusion, imaging, MRM or MS1-only data, go to [Other acquisition types](#other-acquisition-types).

### Choose how to obtain a spectrum for each feature

<a id="build-a-batch-for-your-lc-dda-study"></a>

- **LC-DDA.** Choose **Workflow → DDA**. The resolver uses [MS/MS scan pairing](../../module_docs/featdet_ms2_scan_pairing/ms2_scan_pairing.md)
  to assign acquired scans to chromatographic features by precursor *m/z* and RT. On a pilot
  feature, check the scan time against its peak boundaries and inspect other precursor ions in
  the isolation window.
- **LC-DIA, including windowed and all-ion fragmentation.** Choose **Workflow → DIA** for
  HPLC, UHPLC or HILIC. The wizard adds the **DIA pseudo MS2 builder** before alignment.
  Check that the imported file distinguishes survey and fragmentation scans and preserves
  the isolation windows for windowed DIA. The builder compares fragment and precursor chromatograms.
  Set **Minimum DIA correlated points** according to how often the instrument sampled that window
  across an LC peak. Choose **Minimum DIA correlation coefficient** using a known lipid.
  Both values are DIA workflow settings you choose separately from the LC feature estimates.
  Right-click the feature row and open **Show → Pseudo spectrum** to compare the fragment
  traces with the precursor trace in the [DIA spectrum view](../../module_docs/filter_diams2/dia_pseudo_ms2_builder.md#visualization).
  Co-eluting lipids can contribute fragments to the same window, especially with all-ion
  fragmentation. Check the traces for each proposed chain before reporting it.
- **LC with ion mobility.** Choose DDA or DIA according to how fragments were acquired,
  then select the matching **Ion mobility** preset. Follow the [LC ion mobility workflow](../imsworkflow/ion-mobility-data-processing-workflow.md)
  to process this data. Confirm that import preserved the mobility dimension. Inspect the
  precursor’s mobility range as well as its RT when checking fragment assignments.

### Build an LC batch

1. Open **mzwizard → Processing wizard**. In **Data**, add your files. Start with a pooled QC
   or representative sample and a blank if you have one. Select your **Sample introduction**
   (e.g., UHPLC or HILIC) and **Mass spectrometer** presets. Leave **Ion mobility** off
   for data acquired without mobility separation. In the MS settings, set **Ion mode**
   to the polarity you want to analyze. For a polarity-switching
   acquisition, prepare separate positive and negative runs.
2. Choose **Workflow → DDA** or **Workflow → DIA** as described above, then enable
   [**Annotation → Annotate lipids**](../../wizard.md#annotate-lipids). If your feature list
   already has assigned fragment spectra, you can run
   [Lipid Annotation directly](../../module_docs/id_lipid_annotation/lipid-annotation.md#configure-a-search).
3. Click **Estimate**, [ask mzassist to run estimation](#estimate-lc-settings-with-mzassist),
   or set the values from your chromatograms and spectra. Check the ion mode and inspect
   a few narrow and weak peaks in the [raw data overview](../../visualization_modules/raw_data_overview/raw_data_overview.md).
4. Click **Create batch**. Open **Lipid Annotation → Setup** and choose your analysis type,
   lipid classes, chain ranges, adduct exclusions and fragment settings using the
   [settings table above](#follow-a-feature-through-the-batch). The wizard starts with a wider
   class search than the plasma example. For a cohort, check the [alignment step](../lcmsworkflow/lcms-workflow.md#feature-alignment).
   Verify its sample-to-sample *m/z* and RT tolerances against features observed in multiple injections.
   Click **Save** to keep the edited queue as a new `.mzbatch`, then **OK** to process your
   pilot files.

### Check a pilot before processing the full study

Follow a standard or a familiar lipid from its raw extracted-ion chromatogram to its feature
row. Check the peak boundaries and whether the expected diagnostic ions survive mass detection.
For DDA, inspect the paired scan. For DIA, inspect the precursor and fragment traces in the
pseudo spectrum. For example, NIST row 4102 spans 10
MS1 data points and has two paired HCD scans. Your chromatography and duty cycle determine
how many points and spectra to expect. If the feature disappears, keep intermediate feature
lists on the pilot run and inspect the first step where it is lost. Use the
[workflow optimization guide](../optimization/workflow_optimization.md) to test changes to
that step.

For repeat injections from the **same acquisition method**, a saved batch is a starting point.
Check the pilot again when the matrix, gradient, instrument or collision energy changes.
For a cohort, check that the same standard or QC feature aligns across injections and compare
sample and blank signals if a blank is available. Once the pilot passes these checks, load the
saved batch, select the full set of files in **Import MS data → Setup**, and run it.

**What happens on a polarity-switching file?** We also ran the supplied settings on a Q Exactive HF
file. To repeat the test, find `raw/Lipidomics/1-1.raw` in the
[MassIVE MSV000084187 file list](https://massive.ucsd.edu/ProteoSAFe/dataset_files.jsp?task=4e56eb11276f4e9b9a80552b50b5c986).
All 7,465 scans passed the `FTMS*` import filter, including 627 MS1 surveys of each polarity.
With the builder set to positive, mzmine returned 255 rows with positive-ion lipid matches.
A separate run selecting negative polarity
at import and in the builder returned 93 rows with negative-ion matches. These counts show
which part of the acquisition each run covered. To judge the quality of those assignments,
review the adducts and spectra for that method.

For another vendor’s LC data, check the [file format and import options](../../data_conversion.md).
Chromatogram building, peak resolving, lipid annotation and dashboard review carry over.
Choose fragment assignment by acquisition mode and recheck mass errors, noise levels and peak
widths on that instrument.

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

## Why did mzmine annotate fewer lipids than MS-DIAL or another tool? {#few-lipid-annotations}

mzmine can report fewer lipids because it detected fewer peaks, assigned MS/MS to fewer of
the same peaks, or searched a different set of lipid classes and adducts. Even for the same
spectrum, the two programs can require different fragments or scores to accept a lipid name.
You can distinguish these causes by comparing the feature tables from both programs.

For example, the supplied plasma batch retained lipid annotations on **270 rows** at a
minimum overall quality score of **60%**. Changing only that cutoff to **50%** gave **313
annotated rows**. Both runs detected the same **2,836 features**, and **1,100** had assigned
MS/MS. The lower cutoff admitted candidates on 43 more rows. Their fragment evidence still
needs review.

??? example "Reproduce the cutoff test in mzmine 4.11"

    Run the [plasma example](#get-the-raw-file-and-batch) at 60%. In a fresh project, load
    the same RAW file and batch. In **Lipid Annotation → Setup**, change **Minimum overall
    quality score [%]** to **50%**. Keep the fragment search enabled and **Keep unconfirmed
    annotations** off, and run the batch. In each full feature table, set the
    [**Fragment scans** filter](../../module_docs/lc-ms_featdet/featdet_results/featdet_results.md#search-types)
    to a minimum of **1** to see the 1,100 rows with spectra. In the Lipid dashboard, compare
    annotated rows using **Summary filters → Count mode → Rows**.

    Row **4272** (*m/z* 958.87890, 29.633 min) is present in both feature lists. At 60% it
    has no retained lipid name. At 50% the proposed `TG 18:1_18:2_22:0` scores **57%**.
    Right-click that row in the 50% result and choose **Show → Matched lipid signals** to inspect the
    three chain losses in HCD scan **5442**.

**Compare like with like.** Start with the same QC injection and polarity in both programs
and apply the same blank and sample filters. In an aligned MS-DIAL 5 table, check **Spectrum
reference file name** to see which injection supplied the spectrum. [Export the complete mzmine feature list as
CSV](../../module_docs/io/feat-list-export.md#csv) and keep unnamed peaks in both exports.
Count each feature with an MS/MS-supported lipid annotation once. In MS-DIAL,
**MS/MS assigned** indicates a spectrum is available. Check **MS/MS matched** for evidence
of a spectral match. Tally [suggestions without MS2](https://systemsomicslab.github.io/msdial5tutorial/Explanation%20on%20each%20parameter%20of%20MS-Dial%205.html)
separately. The supplied mzmine batch leaves **Keep unconfirmed annotations** off.

If you want to count *distinct lipid names*, count each name once across adducts and use the
same structural level in both tables. For example, `TG 16:0_18:0_18:1` and `TG 52:1`
agree at sum composition. Only the first name specifies the chains.

**Find where the counts diverge.** Match rows across tables by measured precursor *m/z* and
retention time, using tolerances appropriate for your data. Check the adduct where known and
flag ambiguous pairs. For each class, tally peaks annotated by both tools, by mzmine alone,
and by the other tool alone. In the class with the largest gap, look up those peaks in the
complete tables, including the rows without names.

| What you find in the two tables | What explains the difference or narrows it down |
| --- | --- |
| The other program reports peaks with no corresponding mzmine feature. | Check whether those peaks are present in the raw chromatograms. A peak present there can be lost at import, peak detection or filtering. Compare polarity, minimum peak height and blank filtering for that group. |
| Both detected the peaks, but only one has usable MS/MS for them. | For DDA, compare which MS/MS scans were paired to each peak. For DIA, compare the reconstructed spectra. The [DDA and DIA instructions](#choose-how-to-obtain-a-spectrum-for-each-feature) show where to inspect each. |
| Both have spectra, but a whole class or adduct is missing from mzmine. | Compare the lipid classes and adducts covered by the other program’s library or rules with mzmine’s [Lipid Annotation settings](../../module_docs/id_lipid_annotation/lipid-annotation.md#configure-a-search). Use **Show database** to check whether the selected classes and chain ranges generate the expected precursor. This plasma batch searches ten classes. |
| Both searched the same candidate and only one accepted it, or they assigned different names to the same ion. | Compare the matched fragments for a representative spectrum. Do they support the class, the sum composition or the individual chains? The programs score candidates differently. To test a suspected cutoff, change only that setting in a fresh run and check which candidates appear, as in the plasma example. |
