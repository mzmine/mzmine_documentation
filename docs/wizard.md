# Processing wizard
![mzwizard_logo](img/logo300_mzwizard.png)
The processing wizard reduces the configuration of complex standardized workflows into few
parameters. Those values are used to estimate or calculate all other parameters from spectral
processing over feature detection and alignment to annotation and data export. The mzwizard organizes
the different parts of the instrumental setup to define a workflow split up into: Sample
introduction, IMS, MS instrument, and workflow. Ideas for a workflow? We are open for
ideas and contributions. Feel free to reach out if your workflow might be a candidate for a wizard
setup.


:material-menu-open: **Processing wizard**

!!! tip

    This workflow produces [**Feature lists**](module_docs/lc-ms_featdet/featdet_results/featdet_results.md) 
    as their result. Feature lists are a central part in visualizing the results in the 
    [**Statistics dashboard**](visualization_modules/statistics_dashboard/statistics_dashboard.md) 
    and in the [**Interactive network visualizer**](visualization_modules/interactive_ion_id_netw/interactive_ion_id_netw.md). 

!!! tip
    The mzwizard is split into sections, most importantly, the MS part and the sample introduction.
    Parameters here reflect the sensitivity, resolution, and accuracy of these parts of the hyphenation.
    Selecting one of the default presets actually populates the initial values.

!!! danger
    The defaults are only suggestions and different acquisition methods and instruments produce
    different noise levels etc. The **raw data overview** and **aligned feature lists** are useful to
    optimize these parameters. 

## mzwizard parameter tabs

The numbered callouts match the sections below. The preview at [8](#8-create-batch) shows the
batch queue generated from the UHPLC, TIMS, QTOF, and DDA presets in this example.

[![Processing wizard with numbered callouts for Data, UHPLC, TIMS, QTOF, Filters, Annotation, DDA, and Create batch. The generated batch queue is shown in an inset.](img/wizard.png)](img/wizard.png)

## [1] Data import

Specify all data files that need to be processed. You can drag & drop the data files into the text field.

## [2] Sample introduction system

!!! info
    Depends on the selected sampling system, e.g. **MALDI**, **HPLC**, **DESI**

### Chromatography-based

#### Smoothing

Apply smoothing to the chromatograms. Smoothing should not be used for data low MS1 acquisition
rates (e.g. below 5 data points per chromatographic peak/feature).

Influences batch steps:
[Smoothing](module_docs/featdet_smoothing/smoothing.md)

#### Stable ionization across samples

Used during feature grouping of adducts and other ions of the same molecule. Only use if the
matrix (e.g., salt content, same culture medium, only fresh OR sea water samples) and ionization
efficiencies are comparable across the whole study.

Influences batch steps:
[Correlation grouping](module_docs/id_ion_networking/metacorr/metacorr.md)

#### Apply Retention time correction

Applies scan-based retention time correction (see
[Retention time correction of scans](module_docs/norm_rt_calibration_scans/scan-based-rt-corr.md))
to reduce RT deviations between samples before chromatogram building. Common features are
identified across samples and used to correct the scan retention times. Only takes effect when
more than one data file is imported and QC/reference sample files are available. Off by default.

Influences batch steps:
[Retention time correction of scans](module_docs/norm_rt_calibration_scans/scan-based-rt-corr.md)

#### Crop retention time

Crops the chromatograms at these retention time values. Useful to cut off the start and the end of
the chromatograms. The start is often diverted into the waist and the end often contains the cleanup
procedure.

Influences batch steps:
[Chromatogram building](module_docs/lc-ms_featdet/featdet_adap_chromatogram_builder/adap-chromatogram-builder.md)
[Local minimum feature resolver](module_docs/featdet_resolver_local_minimum/local-minimum-resolver.md) (Calculation of [chromatographic threshold](module_docs/featdet_resolver_local_minimum/local-minimum-resolver.md#chromatographic-threshold))

#### Max peaks in chromatogram

An estimate of the number of isomers and isobaric ions in the chromatograms. Used to estimate the
percentage of data points that hold useful data for the feature resolving step. (Chromatographic
threshold in local minimum resolver).

Influences batch steps:
[Local minimum feature resolver](module_docs/featdet_resolver_local_minimum/local-minimum-resolver.md) (Calculation of [chromatographic threshold](module_docs/featdet_resolver_local_minimum/local-minimum-resolver.md#chromatographic-threshold))

#### Minimum consecutive scans

Only keep chromatograms and features with at least X data points in retention time dimension.

Influences batch steps:
[Local minimum feature resolver](module_docs/featdet_resolver_local_minimum/local-minimum-resolver.md),
[Smoothing](module_docs/featdet_smoothing/smoothing.md), [Gap filling](module_docs/gapfill_peak_finder/gap-filling.md)

#### Approximate feature FWHM

The full-width at half maximum of peaks in retention time dimension. Best extracted from the feature
tables of already processed test datasets or from the raw data overview.

Influences batch steps:
[Local minimum feature resolver](module_docs/featdet_resolver_local_minimum/local-minimum-resolver.md),
([Minimum search range](module_docs/featdet_resolver_local_minimum/local-minimum-resolver.md#minimum-search-range-rtmobility-absolute))

#### RT tolerance (intra-sample)

Retention time tolerance to group adducts and isotopes of the same molecule. The comparison is
performed within each individual sample, usually leading to small variance.

Influences batch steps:
[Isotope grouping](module_docs/filter_isotope_filter/isotope_filter.md),
[Correlation grouping](module_docs/id_ion_networking/metacorr/metacorr.md)

#### RT tolerance (sample-to-sample)

Retention time tolerance to align features across all samples. Dependent on retention time shifts.

Influences batch steps:
[Join Aligner](module_docs/align_join_aligner/join_aligner.md),
[Gap filling](module_docs/gapfill_peak_finder/gap-filling.md),
[Local compound database search](module_docs/id_prec_local_cmpd_db/local-cmpd-db-search.md)

### Imaging based

!!! info
    Supported techniques: **MALDI**, **SIMS**, **DESI**, **LDI**

#### Minimum number of pixels

The minimum number of pixels containing the same m/z.
Influences batch steps:
[Image Builder](module_docs/imaging_featdet/featdet_image_builder/image-builder.md)


## [3] Ion mobility instrument

#### Smoothing

Applies smoothing to the ion mobilograms. This should be enabled for long ramp times in TIMS
instruments.

Influences batch steps:
[Smoothing](module_docs/featdet_smoothing/smoothing.md#mobility-dimension)

#### Minimum consecutive scans

The number of consecutive scans/datapoints in a valid ion mobilogram and feature. Increase this for
longer ramps in TIMS instruments.

Influences batch steps:
[Smoothing (mobility dimension)](module_docs/featdet_smoothing/smoothing.md#mobility-dimension),
[Local minimum resolver (mobility dimension)](module_docs/featdet_resolver_local_minimum/local-minimum-resolver.md#resolving-the-ion-mobility-dimension)

#### Approximate feature FWHM

The full-width at half maximum for IMS features with regard to the IMS dimension.

Influences batch steps:
[Local minimum resolver (mobility dimension)](module_docs/featdet_resolver_local_minimum/local-minimum-resolver.md#resolving-the-ion-mobility-dimension)

## [4] MS instrument, e.g., Orbitrap, QTOF, FTICR

#### Noise threshold (MS1/MS2)

Choose the mass detector from the drop down menu. Choose the **Factor of lowest signal** for both
centroided or profile data where each spectrum contains noise signals, often represented by many
signals at the same low intensity (spectral grass). This may correspond to static noise or single
counts. If the spectra are free of noise, for example
because they were already filtered, use an **absolute intensity** threshold.

Depending on the selected mass detector, separate absolute noise levels or factors are defined to
threshold spectra of MS level 1 and 2 (or above). So the MS2 noise level is used for MSn data with
level > 1. These parameters can be optimized by looking at the spectral raw data in the raw data
overview.

!!! info
    We recommend the **Factor of lowest signal** setting for Orbitrap instruments and the 
    **Absolute intensity** setting for TOF instruments. 

Influences batch steps:
[Mass detection (MS1, MSn)](module_docs/featdet_mass_detection/mass-detection.md) 1/5th of the value
is used
for [ion mobility scans](terminology/ion-mobility-terminology.md#accumulations-mobility-scans-and-frames).

#### Minimum feature height

The minimum height of chromatograms and features.

Influences batch steps:
[Chromatogram builder](module_docs/lc-ms_featdet/featdet_adap_chromatogram_builder/adap-chromatogram-builder.md),
[Local minimum feature resolver (RT dimension)](module_docs/featdet_resolver_local_minimum/local-minimum-resolver.md),
[Local minimum feature resolver (IMS dimension)](module_docs/featdet_resolver_local_minimum/local-minimum-resolver.md),
[DIA pseudo MS2 builder](module_docs/filter_diams2/dia_pseudo_ms2_builder.md),
[RT Calibration](module_docs/norm_rt_calibration/norm_rt_calibration.md)

#### Scan-to-scan m/z tolerance

Relative and absolute m/z tolerance. Always applies the maximum tolerance based on the m/z this
means that smaller and higher values are stronger affected by the absolute and relative tolerance,
respectively.
Used to find the same signal in different scans when connecting chromatograms. Reflects on the mass
accuracy between scans in the same raw data file.

Influences batch steps:
[Mobility scan merging](module_docs/featdet_mobility_scan_merging/mobility-scan-merging.md),
[Chromatogram builder](module_docs/lc-ms_featdet/featdet_adap_chromatogram_builder/adap-chromatogram-builder.md),
[Gap filling](module_docs/gapfill_peak_finder/gap-filling.md),
[Lipid annotation (MS2)](module_docs/id_lipid_annotation/lipid-annotation.md),
[Spectral library search](module_docs/id_mzatlas_library_search/mzatlas.md),
[Spectral/ Molecular Networking](module_docs/group_spectral_net/molecular_networking.md),
[DIA pseudo MS2 builder](module_docs/filter_diams2/dia_pseudo_ms2_builder.md)

#### Feature-to-feature m/z tolerance

Relative and absolute m/z tolerance. Always applies the maximum tolerance based on the m/z this
means that smaller and higher values are stronger affected by the absolute and relative tolerance,
respectively.
Used to group isotopes and adducts of the same molecule. Those m/z values are already averaged over
their features and should have lower m/z differences that the scan to scan tolerance.

Influences batch steps:
[Isotope filter](module_docs/filter_isotope_filter/isotope_filter.md)
[Isotope finder](module_docs/filter_isotope_finder/isotope_finder.md)
[Ion identity networking](module_docs/id_ion_networking/iin/iin.md)
[Duplicate filter](module_docs/filter_duplicate_features/duplicate_feature_filter.md)

#### Sample-to-sample m/z tolerance

Relative and absolute m/z tolerance. Always applies the maximum tolerance based on the m/z this
means that smaller and higher values are stronger affected by the absolute and relative tolerance,
respectively.
Used to align features across samples. Those m/z values are already averaged over their features but
originate from different samples.

Influences batch steps:
[Join Aligner](module_docs/align_join_aligner/join_aligner.md)
[Local compound database search](module_docs/id_prec_local_cmpd_db/local-cmpd-db-search.md)
[Lipid annotation (MS1)](module_docs/id_lipid_annotation/lipid-annotation.md)

[//]: # ([ADAP aligner]&#40;module_docs/align_adap/align_adap_gc.md&#41;)

## [5] Filters

#### Original feature list

Options to either _keep_ or _remove_ the original feature lists. _Keep_ is valuable during workflow
optimization whereas _remove_ saves resources and allows for more performant processing or large
datasets. (See section on performance).

Influences batch steps:
all batch steps that create a new feature list.

#### Min samples per aligned feature

Only keep aligned features that were detected in at least n samples. This parameter should usually
scale with the sampleset size and if samples are relatively similar from their compounds. Uses the
maximum of an absolute and relative value.

Influences batch steps:
[Feature list rows filter](module_docs/feature_list_row_filter/feature_list_rows_filter.md#min-aligned-samples)

#### Only keep features with 13C

Detect isotope pattern and only keep feature with valid 13C isotope pattern.

Influences batch steps:
[Feature list rows filter](module_docs/feature_list_row_filter/feature_list_rows_filter.md#validate-13c-isotope-pattern)

## [6] Annotation

#### Local compound database 

- Specify the database file (csv or tsv format).
- Select precursor m/z option to either
    - calculate from given neutral mass (or formula/structure)
    - use provided precursor m/z in column
- Filename column is only used for the library generation workflow
- Columns map the table column headers to the internal names in mzmine
    - Select data types present in local compound database

#### Annotate lipids

For LC lipidomics, choose **DDA** or **DIA** under **Workflow** according to how the
instrument acquired the fragment spectra. Enable **Annotate lipids** under **Annotation**.
Select **Create batch**, then open **Lipid Annotation** in the queue to [configure the
lipid search](module_docs/id_lipid_annotation/lipid-annotation.md#configure-a-search).
Set the lipid classes, chain ranges, adduct exclusions and fragment search for your acquisition.

The wizard's lipid step starts broad. It selects **all** lipid classes and allows chains of 4 to
26 carbons with 0 to 6 double bond equivalents. The MS1 tolerance comes from
[Sample-to-sample m/z tolerance](#sample-to-sample-mz-tolerance) (for QTOF presets, its absolute
value with 5 ppm), and the MS2 tolerance from [Scan-to-scan m/z tolerance](#scan-to-scan-mz-tolerance).
**Lipid analysis type** follows the **Sample introduction** preset, and the fragment search uses
**Input scans → All scans**. The supplied plasma example batch is narrower: 10 classes and 12 to
26 carbons per chain. Under **Advanced**, the generated step lists every ion type in **Ions to
ignore**. If you enable **Advanced**, clear that list first and select only the adducts you want
to exclude. Otherwise every ion type is excluded and no lipid is annotated.

Use the [LC-MS/MS lipidomics guide](workflows/lipidomics/lc-msms-lipidomics.md#using-your-own-data)
to set up a batch with mzassist or in the wizard and check a lipid assignment on your own files.

#### Spectral library files

Select all spectral libraries to import and use during spectral library matching to annotate
compounds in the final aligned feature list. See
[supported spectral libraries](module_docs/io_spectral_library_import/supported_spectral_libraries.md)
for the supported formats and downloads of open libraries.

Influences batch steps:
[Spectral library search](module_docs/id_mzatlas_library_search/mzatlas.md)

Influences batch steps:
[Local compound database](module_docs/id_prec_local_cmpd_db/local-cmpd-db-search.md)

## [7] Workflows

Most of the parameters in the workflow section define data output and some workflow specific
parameters.

### General parameters

- Apply [spectral networking](module_docs/group_spectral_net/molecular_networking.md) (FBMN/IIMN): Will compare all MS2 spectra across features to form
  molecular networks by spectral similarity.
- Define an export path and base file name, e.g., *"D:\analysis\date_project"*  this will create a
  new folder and save all files from export modules there. Each module will add a specific suffix to
  the file name.
- Export for molecular networking (e.g., GNPS, FBMN, IIMN, MetGem): Will export all files for
  molecular networking
- Export for SIRIUS: Will export all files needed for SIRIUS
- Export annotation graphics: Exports annotations like spectral library matches, lipid matches, etc.
  to graphical reports. Contains options to also export chromatographic/ion mobility shapes, images,
  and other plots.

### Workflow parameters and descriptions

#### DDA

The data-dependent acquisition workflow is the default non target workflow. We recommend to also use
this workflow for targeted analysis and combine it with the [Local compound database search](module_docs/id_prec_local_cmpd_db/local-cmpd-db-search.md) or [Spectral library search](module_docs/id_mzatlas_library_search/mzatlas.md) annotation modules.

#### DIA

The data-independent acquisition workflow processes MSe, broadband CID and all-ion fragmentation
experiments, as well as windowed DIA. Choose **DIA** with an HPLC, UHPLC or HILIC preset.
Before alignment, the [DIA pseudo MS2 builder](module_docs/filter_diams2/dia_pseudo_ms2_builder.md)
assembles a pseudo MS/MS spectrum for each feature. **DIA pseudo MS2 algorithm** determines
how mzmine pairs fragments with MS1 features.

- **Auto** _(default)_ — selects the algorithm and its correlation settings per file, see
  [Auto](module_docs/filter_diams2/dia_pseudo_ms2_builder.md#auto-recommended). Files without DIA data are
  skipped.
- **ZT Scan** — for SCIEX ZT Scan DIA. Currently the same as **Auto**: uses the sliding m/z window
  if mzmine pro is available, otherwise RT correlation.
- **RT correlation** — RT correlation with your own **Minimum correlation coefficient**
  (default 0.80) and **Minimum correlated points** (default 5, minimum 3).

Presets saved with the former **Minimum DIA correlation coefficient** and **Minimum DIA correlated
points** load as **RT correlation** with these values.

!!! warning

    With **Auto**, SCIEX ZT Scan DIA files are processed with the sliding m/z window when mzmine pro
    is available, so new workflows on this data produce different pseudo MS2 spectra than with
    RT correlation. Select **RT correlation** to keep the previous behaviour.

#### Library generation

More method and contributor **metadata** is required to build spectral libraries. This workflow
produces reference libraries with options to filter and merge spectra.

#### Imaging
!!! info
    This workflow is only available for the sampling techniques: **MALDI**, **LDI**, **DESI**, **SIMS**

Select if you want to co-localize images.

#### Target plate
!!! info
    This workflow is only available for the sampling technique: **MALDI** (Bruker timsTOF only)

Select if you want to co-localize images.

#### Spectral deconvolution
!!! info
    This workflow is only available for the sampling technique: **GC-EI** 

Select the minimum number of signals in a deconvoluted spectrum

## Advanced mode: parameter customization {#advanced-mode}

The wizard only exposes the most important parameters. All other module parameters are derived
from them or use fixed defaults. **Advanced mode** lets you set any parameter of a module in the
created batch directly from the wizard, so you don't have to edit the batch every time.

Switch on **Advanced mode** in the wizard's tab header to show the **Parameter Customization** tab.
The checkbox in the tab header turns the customization on or off. The overrides are only applied to
the created batch when **Advanced mode** is on and the checkbox is checked.

Switching off **Advanced mode** also unchecks the checkbox. Your overrides are kept, but they are no
longer applied. To use them again, switch on **Advanced mode** and check the checkbox.

To add an override:

1. Select a module in **Select Module**. Use ++ctrl+f++ to search the module list.
2. Select a parameter in **Parameters**.
3. Set its value in the **Parameter Editor**.
4. Choose in **Apply to module occurrence** whether the value is applied to the **First**, **Last**
   or **All** batch steps that use this module. Some modules appear several times in a workflow,
   e.g., the local minimum resolver for the retention time and the mobility dimension.
5. Click **Add**.

The **Parameter Overrides** table lists all overrides. Select one to change it with **Override**,
or delete it with **Remove**. **Clear All** removes all overrides.

When the batch is created, each override replaces the value that the wizard would otherwise
set. Overrides for a module that is not part of the created batch are ignored.

!!! warning

    [Estimate](module_docs/wizard_optimizer/wizard_estimate.md) and
    [Optimize](module_docs/wizard_optimizer/wizard_optimize.md) reset the Customization step and
    remove all overrides, including the ones you added. Afterwards, the step only contains their
    own overrides, if any, and **Advanced mode** is switched on only if there are overrides.

The overrides are saved with the wizard presets when the *Customization* part is selected for
export.

## [8] Create Batch

Select **Create batch** to open the generated queue. Double-click a step or select it and click
**Setup** to edit its parameters. Select **OK** to run the batch. See
[Batch mode processing](workflows/batch_processing/batch-processing.md) for the other queue controls.

[![Full Batch mode dialog for the UHPLC–TIMS–QTOF DDA example, with available modules, the 22-step queue, and the Setup and OK buttons.](img/wizard_batch.png)](img/wizard_batch.png)

## Optimizing the wizard workflow

While the presets of the processing wizard will produce good results out of the box for many 
instrument types and combinations, it may be worth optimizing specific workflow steps to achieve 
even better results. There are two ways to optimize the wizard workflow.

1. By optimizing the parameters in the wizard steps. The wizard can do this automatically:
   [**Estimate**](module_docs/wizard_optimizer/wizard_estimate.md) derives the parameters from the
   raw data in seconds to minutes, and [**Optimize**](module_docs/wizard_optimizer/wizard_optimize.md)
   improves them further by running the wizard workflow repeatedly.
2. By optimizing individual steps in the [created batch](#8-create-batch).

A step-by-step approach is detailed in the 
[workflow optimization guide](workflows/optimization/workflow_optimization.md).

{{ git_page_authors }}

