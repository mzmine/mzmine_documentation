---
title: LC-MS/MS lipidomics workflow for lipid annotation
description: Annotate lipids in LC-MS/MS data with mzmine. Set up DDA or DIA processing and use a worked Thermo RAW example to tell which fragments support individual chains or sum composition.
---

# Analyze LC-MS/MS lipidomics data in mzmine

Which lipids can you annotate in your LC-MS/MS data, and how specific can you be about their
structure? mzmine detects chromatographic peaks and assigns tandem mass spectra where available.
**Lipid Annotation** proposes lipid names from the precursor mass and checks the spectra
for fragments expected for each lipid class and adduct. The built-in rules work without
a spectral library.

Use the [workflow for your own data](#using-your-own-data) to build a batch and verify a
first annotation. To learn what the fragments can tell you, [run the Thermo RAW plasma
example](#get-the-raw-file-and-batch). One spectrum supports individual chains
(**TG 16:0_18:0_18:1**) and another supports the combined chain composition (**PC 38:4**).

## Using your own data

### Choose the workflow for your acquisition {#choose-how-to-obtain-a-spectrum-for-each-feature}

<a id="build-a-batch-for-your-lc-dda-study"></a>

In **mzwizard → Processing wizard**, choose **Workflow** by how the instrument acquired the
fragment spectra (labeled MS2 in mzmine). Check the acquisition method or ask the facility whether it used
data-dependent acquisition (DDA) or data-independent acquisition (DIA). The same vendor
and file format can be used for both.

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

If your feature list already has assigned fragment spectra, run **Feature list methods →
Annotation → Search spectra → Lipid Annotation** on that list. When it finishes, use the
same steps to [verify a lipid annotation](#verify-a-lipid-annotation). See the
[Lipid Annotation search settings](../../module_docs/id_lipid_annotation/lipid-annotation.md#configure-a-search)
to configure the search on an existing list.
For infusion, imaging, targeted MRM or MS1-only data, see [Other acquisition types](#other-acquisition-types).

### Build a batch for a pilot sample {#build-an-lc-batch}

Install and sign in to the desktop application before opening the wizard. See
[Getting started](../../getting_started.md#install-update).

1. Open **mzwizard → Processing wizard**. In **Data**, add a pooled quality control (QC) or
   representative sample, plus a blank if available. Add multiple injections if you need
   to check alignment. Choose the supported native file or
   acquisition directory for your instrument. If conversion is required, use mzML that retains
   MS1 and MS/MS scans, precursor information and retention times. Check the [file format
   and conversion options](../../data_conversion.md).
2. Select your **Sample introduction** and **Mass spectrometer** presets. Set **Ion mode** for
   the polarity to analyze. For a polarity-switching file, prepare separate positive and negative
   runs. Leave **Ion mobility** off for data acquired without mobility separation.
3. Choose **Workflow → DDA** or **Workflow → DIA** as above. Enable
   [**Annotation → Annotate lipids**](../../wizard.md#annotate-lipids). For DIA, **Minimum
   DIA correlated points** and **Minimum DIA correlation coefficient** are under **Workflow**.
   Check those values using the precursor and fragment traces from the pilot.

### Estimate the peak detection settings

Click **Estimate** in the wizard to get starting values from your files. Review the
results and confirm the ion mode before creating the batch.

#### Estimate LC settings with mzassist

To run the same estimate from an assistant, [set up mzassist](../../pro/mzassist-setup.md) to connect a desktop AI assistant to mzmine.
Select your files in **mzwizard → Processing wizard → Data**, then ask the connected
assistant to run the estimate.

> Estimate feature-detection settings for my LC lipidomics files. Show the before-and-after
> values, how many files contributed, and which values came from a rule. Stop before batch processing.

mzassist runs mzmine’s native estimator and reports the changes it applied to the wizard.
From MS1 isotope traces, mzmine can estimate peak width (full width at half maximum, FWHM),
minimum consecutive scans, minimum feature height and MS1 scan-to-scan *m/z* tolerance.
With features matched across at least two files, it can also estimate alignment tolerances
for *m/z* and retention time. Run estimation before customizing the batch. It replaces the
selected files’ MS1 mass lists and resets the wizard’s **Customization** step. The
[estimation reference](../../module_docs/wizard_optimizer/wizard_estimate.md#estimated-parameters)
explains how mzmine chooses files and calculates each value.

**Check the fragment settings separately.** In absolute-intensity mode, mzmine estimates
MS1 noise from isotope traces. In factor-of-lowest-signal mode, it starts with a factor of 5.
The MS2 noise setting is the MS1 value divided by 2.5 in either mode. The wizard also copies
the scan-to-scan *m/z* tolerance into the lipid fragment search. Inspect a weak diagnostic
ion and the mass errors of known fragments to check both settings on your instrument. See
the [first analysis with mzassist](../../pro/mzassist-first-analysis.md#prepare-a-simple-method)
to follow the estimation step in context.

### Check the processing settings {#follow-a-feature-through-the-batch}

Click **Create batch** in the wizard to open the queue of processing steps. Select a step
and click **Setup** to inspect it. Check feature detection, spectrum assignment and lipid
search settings before running the queue.

The same LC processing steps carry over between vendors. Review the import filters and use
your own peak widths, noise levels and mass errors. The supplied plasma batch uses an
`FTMS*` scan filter specific to that file. If you reuse its queue for a different file,
review **Import MS data → Advanced import → Scan filters**. Clear **Scan definition** if
you want to include scans with other descriptions.

| When you check this step | What to look for |
| --- | --- |
| **Import MS data → Advanced import** | Check scan levels and polarity. Set MS1 and MS2 noise separately so weak reproducible peaks and diagnostic fragments survive mass detection. In the [raw data overview](../../visualization_modules/raw_data_overview/raw_data_overview.md), inspect the spectrum and enable **Show mass list** to see which ions survived. |
| **Chromatogram builder**, **Smoothing**, and **Local minimum feature resolver** | Open extracted-ion chromatograms of standards or representative peaks. Make sure a narrow peak has enough scans to meet the minimum scan count. Check that the *m/z* window covers the measured drift and that smoothing preserves separate peak apices. |
| **MS/MS scan pairing** for DDA | Compare the recorded precursor *m/z* with the feature *m/z* to check the pairing tolerance. **Use feature edges** limits pairing to scans acquired within the peak boundaries. Inspect the isolation window for nearby precursors that could contribute fragments. |
| **DIA pseudo MS2 builder** for DIA | Check the minimum points against the number of scans that sampled the window across a typical peak. Use a standard or familiar lipid to check the minimum correlation. Look for settings that retain diagnostic fragments that follow the precursor peak and exclude fragment traces that peak elsewhere. |
| **Lipid Annotation** | Choose the separation under **Lipid analysis type**, such as reversed phase or HILIC. Select **Lipid classes** and click **Show** beside **Side chain parameters** to set chain lengths and double bond equivalents. Use **Advanced → Ions to ignore** to exclude adducts incompatible with your polarity and mobile-phase additives. |
| **Lipid Annotation → Search for lipid class specific fragments in MS/MS spectra** | Enable the search and click **Show** to configure the fragment tolerance and which spectra to search. Leave **Keep unconfirmed annotations** off for assignments that require fragment evidence. Set MS1 and MS2 tolerances from mass errors measured at each level. See the [Lipid Annotation settings reference](../../module_docs/id_lipid_annotation/lipid-annotation.md#configure-a-search) for the search options. |

### Check a pilot before processing the full study

In the batch window, click **Save** to keep the edited queue as a `.mzbatch` file, then
click **OK** to process the pilot. Find the result in the main window’s **Feature lists** pane.

#### Verify a lipid annotation

1. Pick a standard or familiar lipid with an expected precursor *m/z* and retention time.
   In **MS data files**, double-click the raw file to open **Raw data overview**. Select
   **Show XIC** and enter a mass range around the expected *m/z* to display its extracted-ion
   chromatogram. Find the peak at the expected retention time, then look for the corresponding
   *m/z* and retention time in the feature list.
   If the raw peak is missing from the list, use the
   [workflow optimization guide](../optimization/workflow_optimization.md#determine-which-step-to-optimize)
   to find where it disappears.
2. Check the spectrum associated with the row. For DDA, right-click the row and choose
   **Show → Most intense MS/MS** to see whether it has a paired scan. Compare the scan time
   with the feature’s peak boundaries and check the isolation window for nearby precursors.
   For DIA, right-click the row and choose **Show → Pseudo spectrum** to compare each
   diagnostic fragment trace with the precursor peak. Co-eluting lipids can contribute
   fragments to the same window. See the [DIA spectrum view](../../module_docs/filter_diams2/dia_pseudo_ms2_builder.md#visualization)
   for details. If the row has no assigned spectrum, check scan pairing or pseudo-spectrum
   construction for that feature.
3. If the row has a lipid annotation, right-click the list in **Feature lists** and choose
   **Show lipid dashboard**. Select the row in the table and read the annotation and adduct in
   **Lipid annotation quality**. In **Matched lipid signals**, check whether the highlighted
   peaks establish the class or also support individual chains. For a row with an assigned
   spectrum but no lipid name, check the candidate classes and adducts, then use the
   [cutoff example](#few-lipid-annotations) to see how score filtering affects retained results.
   To review more rows, follow the [dashboard review workflow](../../visualization_modules/lipid_annotation_qc_dashboard/lipid_annotation_qc_dashboard.md#typical-review-workflow).

#### Run the full study

For a cohort, confirm that the same standard or QC feature aligns across the pilot injections.
Check the sample and blank signals if you have a blank.
Adjust the [alignment tolerances](../lcmsworkflow/lcms-workflow.md#feature-alignment) from the
observed *m/z* and retention-time differences. Save the batch again if you change any settings
during the pilot. To run the full study, open **Project → Batch mode**, load that batch, and
select the study files in **Import MS data → Setup**. Recheck
the pilot if the acquisition method, sample matrix, instrument or collision energy changes.

??? example "Why run each polarity separately?"

    We also ran the plasma batch settings on a polarity-switching Q Exactive HF file.
    To repeat the test, find `raw/Lipidomics/1-1.raw` in the
    [MassIVE MSV000084187 file list](https://massive.ucsd.edu/ProteoSAFe/dataset_files.jsp?task=4e56eb11276f4e9b9a80552b50b5c986).
    All 7,465 scans passed the `FTMS*` import filter, including 627 MS1 surveys of each polarity.
    With the builder set to positive, mzmine returned 255 rows with positive-ion lipid matches.
    A separate run selecting negative polarity at import and in the builder returned
    93 rows with negative-ion matches. Review the adducts and spectra for each run to
    judge the quality of those assignments.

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
   `nist-plasma-hcd-4.11.mzbatch`. In **Add Batch Steps**, choose **Replace**. The queue now
   shows the seven steps in the order mzmine will run them.
3. Select **Import MS data**, the first step, and click **Setup**. Next to **File names**,
   click **Select files** and choose the downloaded `.raw` file. Click **OK** to return to the
   queue. Click **OK** in the batch window to start processing.
4. Follow progress in the task overview. When processing finishes, open the **Feature lists**
   tab on the left and look for the list ending in **eics sm r deiso**. In mzmine 4.11.0
   on macOS 27.0.1 (Apple Silicon), it contained **2,836 feature rows**, of which **270** had
   lipid annotations. [Open the Lipid dashboard and inspect the two results](#review-the-two-lipids).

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
   separately. Under **Raw data information → Matched Scan number**, check for scan **5285**.
   The scan number identifies the spectrum in the RAW file. The plot marks calculated masses,
   which can differ slightly from the measured values in the tables below.
4. Return to the dashboard and replace **4102** with **1992** in the **ID** filter. Select
   the second row and open its matched spectrum the same way. Check for scan **3413** and
   compare what the highlighted ions tell you about the two lipids.

[![Lipid dashboard with 4102 in the ID filter at the bottom, the TG quality card in the upper center and the three annotated fragment peaks at upper right.](nist-plasma-lipid-dashboard.png)](nist-plasma-lipid-dashboard.png)

With row 4102 selected, the summary still counts 270 annotated rows across the list. The
**68% Overall quality** and **60% explained intensity** in the quality card refer to this TG
match.

#### TG chain losses support a molecular-species annotation {#row-4102-identifies-three-fatty-acyl-chains}

In the NIST plasma run, three fragment ions support reporting the triacylglycerol
**TG 16:0_18:0_18:1** at *molecular-species level*. Each ion forms when the ammonium
adduct loses ammonia and one fatty acid. The mass lost identifies the carbon count and
number of double bonds in that chain.

Row **4102** is the feature at **m/z 878.81614** and **28.820 min**. In HCD scan
**5285** at **28.864 min**, look for these products of `[M+NH4]+`.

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

#### PC precursor mass and headgroup fragments support the sum composition {#row-1992-supports-only-the-combined-chain-composition}

In the NIST plasma run, the sodiated precursor mass and three headgroup-related fragments
support reporting the phosphatidylcholine **PC 38:4** at *species level*. Its two fatty acyl
chains contain 38 carbons and four double bonds in total. The matched fragments carry no
information about how those carbons and double bonds are divided between the chains.

Row **1992** is the feature at **m/z 832.58110** and **20.693 min**. The quality card
gives the `[M+Na]+` match **74% overall quality**. Look for its three products in HCD
scan **3413** at **20.630 min**.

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

### Inspect the settings used in the example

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

??? note "Which ten lipid classes are selected?"
    The batch includes DG, TG, diacyl PC, alkylacyl PC, LPC, PE, LPE, ceramides
    (N-acylsphingosines and N-acylsphinganines), sphingomyelins and cholesterol esters.
    For the two examples, the relevant selections are **TG Triacylglycerols** and
    **PC Diacylglycerophosphocholines**. See the [Lipid Annotation setup](../../module_docs/id_lipid_annotation/lipid-annotation.md#configure-a-search)
    for class selection, adduct exclusions and the settings that control which matches are retained.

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
