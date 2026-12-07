# Analyze mass spectrometry imaging data in mzmine { #imaging-workflow }

<span id="procedure-overview"></span>mzmine builds ion images from mass spectrometry imaging data,
including MALDI. An ion image shows the signal in one *m/z* window across the sample. The mass
spectrum at a pixel shows which signals were measured at that position. Use this guide to open a
raw acquisition with spatial coordinates, map a signal and find its image in a processed feature
list. To try it with public data, [reproduce the imzML feature](#reproduce-the-imzml-feature).
If you already have imaging and LC-MS/MS feature lists from the same specimen,
[match an LC feature to its ion image](lc-msms-ion-images.md#align-the-lc-and-imaging-features).

## Import your imaging data { #supported-data-formats }

Open the **MS data files** tab in the mzmine main window. In your computer’s file browser, locate the
data from your imaging experiment. For import options, see [Raw data import](../../module_docs/io/data-import.md).

- **imzML files (Windows, macOS or Linux).** Drag only the `.imzML` file into the tab. Leave the
  matching `.ibd` file in the same folder. For example, if your files are named `sample.imzML` and
  `sample.ibd`, drag `sample.imzML`. mzmine reads the spectra from the companion file automatically.
- **Bruker imaging data (Windows or Linux).** Drag the entire folder ending in `.d` into the tab, for
  example `E39c_DHB_pos2.d`. Keep its contents together. TDF and TSF are formats Bruker stores
  *inside* this folder. If you want to use recorded ion mobility for feature detection or matching,
  import the original TDF folder. mzmine’s imzML importer does not read the mobility dimension. See
  [supported formats by operating system](../../data_conversion.md).

## Inspect a spectrum and view your first ion image { #raw-data-import-and-processing }

1. When the dataset appears in **MS data files**, double-click its name to open the **2D visualizer**.
   The two axes show positions on the sample.
2. Click a measured pixel. The panel below the image shows the mass spectrum recorded there.
3. Click a peak in that spectrum. The map now shows the intensity in that peak’s *m/z* window across
   the sample. Note the *m/z* so you can compare the raw image with your processed result.

To practice with a public electrospray imaging acquisition, follow the
[imzML pixel-spectrum exercise](../../visualization_modules/intensity_map/intensity_map_visualizer.md#try-the-imzml-example).

You now have an ion image for one *m/z* window. To find ion images systematically across the same
acquisition, build a feature list.

## Build an imaging feature list { #feature-detection }

1. Open **mzwizard**. In the **Data** tab, add the acquisition under **File names**. For a MALDI
   image, select **MALDI** under **Sample introduction** and **Imaging** under **Workflow**. Choose
   the **Ion mobility** and **Mass spectrometer** settings that match the acquisition.
2. Use the raw spectra to choose an MS1 noise threshold. Imaging spectra are dense and every pixel
   adds a spectrum, so this [mass detection](../../module_docs/featdet_mass_detection/mass-detection.md)
   threshold largely determines processing time and memory use. If mzmine runs out of memory,
   raise the noise level. The scan-to-scan *m/z* tolerance controls
   which peaks mzmine groups across pixels. The minimum pixel count controls how small a spatial
   feature it can retain. If the structure you care about spans only a few pixels, a larger minimum
   can discard it. Leave **Enable deisotoping** off unless you need it. Without chromatographic
   separation, deisotoping can remove unique features that overlap isotope signals. See the
   [imaging settings in mzwizard](../../wizard.md#imaging-based).
3. Choose **Create batch** and review the queue. Mass detection supplies the peaks and **Image
   builder** groups them into ion images. For mobility-resolved TDF imaging, check mass detection at
   frame and mobility-scan levels, followed by the
   [IMS expander](../../module_docs/lc-ims-ms_featdet/featdet_ims_expander/ims-expander.md) and
   [mobility resolving](../../module_docs/featdet_resolver_local_minimum/local-minimum-resolver.md#resolving-the-ion-mobility-dimension).
   Review the [Image builder settings](../../module_docs/imaging_featdet/featdet_image_builder/image-builder.md),
   then choose **OK** to process.

??? "How mzmine builds ion images"

    ![Ion image feature detection and optional mobility processing](mzmine_workflows_3_imaging.png)

    Mass detection and image building produce spatial features. Ion mobility acquisitions add
    mobility processing steps.

## Check a detected feature against the raw image

In **Feature lists**, open the resulting list and find a row near the *m/z* you noted. Its **Images**
cell shows the pixels where mzmine detected the feature. If the column is hidden, use the **+**
button at the top right of the table to show it. To compare the detected feature with the raw
signal, right-click its cell and choose **Show → Image**. The dialog prefills the feature’s *m/z*
bounds and, for mobility-resolved data, its mobility range. Set **Data source** to **Raw data**
and select **OK**. Look for the same spatial pattern in the thumbnail and the raw ion map.

<span id="feature-filtering"></span>If the signal has no corresponding row, check whether it meets
your noise, intensity and minimum pixel thresholds. To refine the resulting list, use the
[Feature filter](../../module_docs/feature_filter/feature_filter.md) or
[Rows filter](../../module_docs/feature_list_row_filter/feature_list_rows_filter.md). To share the
feature table, use **Feature list methods → Export feature list → CSV** and choose the
[CSV export settings](../../module_docs/io/feat-list-export.md#csv).

To view intensity as height across the sample, right-click the row, choose **Show → Feature in 3D**
and select **OK**. For scale bars, comparing several *m/z* windows and other display options, see the
[2D and 3D imaging controls](../../visualization_modules/intensity_map/intensity_map_visualizer.md#imaging-data).

### Reproduce the imzML feature

This example uses one imaging acquisition from an Orbitrap without ion mobility, recorded in
negative ion mode. Its imzML header lists a nanospray inlet as the ion source. In mzmine 4.11.0,
you can reproduce the feature at **_m/z_ 281.2487** and see where its signal appears across the
sample.

1. Save [image-centroid.imzML](https://raw.githubusercontent.com/mzmine/mzmine/0b8392161d8aca1fb6cb836d26830aa73ed7b280/mzmine-community/src/test/resources/rawdatafiles/additional/image-centroid.imzML)
   and [image-centroid.ibd](https://raw.githubusercontent.com/mzmine/mzmine/0b8392161d8aca1fb6cb836d26830aa73ed7b280/mzmine-community/src/test/resources/rawdatafiles/additional/image-centroid.ibd)
   in the same folder (about 63 MB together). If the browser displays the XML, use **Save Link As**
   to keep the `.imzML` filename. Download the [mzmine 4.11 example batch](imzml-example-4.11.mzbatch){download="imzml-example-4.11.mzbatch"}.
2. Start in an empty mzmine project. The batch imports the imaging file for you. In
   **Project → Batch mode**, save any queue you want to keep. Choose **Load**, select the batch,
   then choose **Replace** in **Add Batch Steps**. The queue contains seven steps.
3. Double-click the first step, **Import MS data**. Under **File names**, add your copy of
   `image-centroid.imzML` with `image-centroid.ibd` beside it. Choose **OK** to save the input,
   then **OK** in the batch window to run the queue. Wait for all seven steps to finish.
   The last step, **Save current batch**, has no **Save batch to** path set. It therefore writes
   a copy of the queue as `autosave_batch.mzbatch` into the folder of the imported data.
4. Open **Aligned feature list peak** under **Feature lists**. The example produced 16 rows.
   Enter `281.2437 - 281.2537` in the **_m/z_** filter. Only **row 3** matches, at **_m/z_ 281.2487**
   with a height of about **5,500**. Its **Images** cell shows a band of detected signal along the
   upper and left edges, where the raw ion image also shows stronger signal. The feature image can
   be sparser because it includes only detected signal. In negative mode, this *m/z* is within
   1 ppm of a deprotonated C18H34O2 ion (`[M-H]-`, calculated *m/z* 281.2486). Several isomers,
   such as octadecenoic acids, share this formula, so a compound assignment requires additional evidence.

5. To reproduce the raw ion image below, select `image-centroid.imzML` in **MS data files** and
   choose **Visualization → Raw data → 2D visualizer**. Set **Data source** to **Raw data** and select
   **OK**. This reads the original scan data even after mass detection has created mass lists.
6. In the **Overlays** panel on the right, enter `281.2437-281.2537` in the **_m/z_ or range** field
   and press **Enter**. Look for stronger signal along the upper and left edges, then compare the
   pattern with the **Images** cell in row **3**.

[![Raw 2D ion image at m/z 281.2437–281.2537 with stronger signal along the upper and left edges](imzml-example-ion-map-2d.png)](imzml-example-ion-map-2d.png)

Raw ion image from mzmine 4.11.0 for comparison with the image in row 3. To see the spectrum
at a single pixel, follow the [pixel-spectrum exercise at (43, 8)](../../visualization_modules/intensity_map/intensity_map_visualizer.md#try-the-imzml-example).

To build the same method in mzwizard, select **DESI** under **Sample introduction**, **Orbitrap**
under **Mass spectrometer** and **Imaging** under **Workflow**, and leave **Ion mobility** blank. Set **Absolute intensity** to 500
for **MS1** and 100 for **MS2..MSn**, **Minimum feature height** to 1,000, **_m/z_ tolerance
(scan-to-scan)** to 0.005 *m/z* or 10 ppm, and **Minimum number of pixels** to 25. Turn off
**Enable deisotoping**, **Co-localize images** and **Annotate lipids**. The saved batch also
records the Image builder's consecutive-scan setting of 5.

## What evidence do you have for this ion? { #interpret-a-feature }

- <span id="co-localization"></span>**Spatial distribution.** Run [image co-localization](../../module_docs/group_imagecorrelate/image-colocalization.md), then
  right-click a feature and select **Show → Co-located images** to compare ions with similar distributions.
  Shared spatial patterns can guide follow-up. Several compounds can share a pattern.
- <span id="isotope-pattern-and-annotation"></span>**Isotope pattern.** If your method ran the
  [Isotopic peaks finder](../../module_docs/filter_isotope_finder/isotope_finder.md), right-click
  the feature and select **Show → Isotope pattern**. Compare the measured pattern with the one
  expected for a candidate formula.
- **MS/MS associated with the imaging feature.** If
  you acquired and assigned a fragmentation spectrum, import a reference library, right-click the
  feature row and choose **Search → Spectral library search**. Examine the [matched fragment peaks](../../module_docs/id_spectral_library_search/spectral_library_search.md)
  before reporting a candidate annotation. An MS1 image alone describes where a signal occurs.

### If you also have LC-MS/MS data from the same specimen { #lc-image-aligner }

With an imaging feature list and an LC-MS/MS feature list from the same specimen, you can ask
whether an LC annotation helps explain a signal in the image. Follow
[Match LC-MS/MS features to ion images](lc-msms-ion-images.md) to align the lists and inspect the
LC fragments alongside the image. The worked example uses published sheep-brain measurements
and shows what you can conclude when two LC peaks fit the same image.

??? "How LC and imaging features are aligned"

    ![Integration of LC and MALDI imaging feature lists](mzmine_workflows_4_integrative_MALDI.png)

    The LC-Image Aligner brings LC and imaging features into one list using *m/z* and, when available,
    ion mobility.

## MALDI protocol and webinar { #published-maldi-example }

Procedure 3 of the [Nature Protocols paper](https://www.nature.com/articles/s41596-024-00996-y) works
through an ion mobility imaging experiment. Its public acquisition is `raw/Imaging/E39c_DHB_pos2.d/`
in [MassIVE MSV000090328](https://massive.ucsd.edu/ProteoSAFe/dataset_files.jsp?task=dad8dbba680347aa80711ab5200c0c42).
The [protocol supplement](https://static-content.springer.com/esm/art%3A10.1038%2Fs41596-024-00996-y/MediaObjects/41596_2024_996_MOESM2_ESM.zip)
contains a batch saved in mzmine 3.5.0 and a reference feature table for that protocol. You can also
[watch Ansgar Korf set up an imaging workflow in mzwizard](https://www.youtube.com/watch?v=cGA5WIKcMpM).

{{ git_page_authors }}
