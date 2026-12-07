---
title: Match LC-MS/MS features to ion images in mzmine
description: Align LC-MS/MS and mass spectrometry imaging feature lists from the same specimen and check whether an LC annotation supports an ion image.
---

# Match LC-MS/MS features to ion images in mzmine

To find out whether an LC-MS/MS annotation can help explain an ion image from the same
specimen, match the features by *m/z* and, when the two measurements are comparable, ion
mobility. **LC-Image Aligner** brings the LC peak and the matching image into one feature
table. Check the LC fragments for evidence of the annotation and check whether other
LC peaks also fit the image before assigning it a name.

- If you have processed LC and imaging feature lists, start at [Align the features](#align-the-lc-and-imaging-features).
- If you have the raw files, start at [Prepare the two feature lists](#prepare-one-lc-feature-list-and-an-imaging-feature-list).
- To try the matching decision without processing raw files, use the [published sheep-brain tables](#compare-two-candidate-image-features-using-the-published-tables).

## Prepare one LC feature list and an imaging feature list

1. Use your specimen records to pair the LC extract with the imaged section. Record the specimen
   ID, source filenames and polarity for each acquisition. Pick measurements that can contain
   the same ion form, for example `[M+H]+` in both acquisitions.
2. Process the LC-MS/MS files in mzmine and retain the assigned fragment spectra. If you have
   multiple LC injections, align them first to produce one LC feature list. Follow the
   [LC-MS workflow](../lcmsworkflow/lcms-workflow.md) or the
   [LC ion mobility workflow](../imsworkflow/ion-mobility-data-processing-workflow.md).
3. Process the imaging data in the same mzmine project. Check that the source feature list
   contains ion images from the expected file. Retain the mobility information in both
   lists if you plan to use it for matching. Follow the [MS imaging workflow](imaging-workflow.md).

## Align the LC and imaging features

Start with one processed LC feature list and at least one processed imaging feature list
from the paired specimen in the same mzmine project.

1. In the source LC feature list, find a peak of interest by *m/z* and retention time and
   note its **ID**. Right-click the row and choose **Show → Most intense MS/MS** to check that
   there is an LC spectrum you can use to review the annotation.
2. Choose **Feature list methods → Alignment → LC-Image Aligner**. Under **Feature lists**,
   select those lists. Keep the source lists open for comparison.
3. Set **m/z tolerance (sample-to-sample)** using the differences measured for reference ions present in both
   acquisitions. If both lists have comparable mobility measurements, use the same
   reference ions to set **Mobility tolerance**. Otherwise, search by mass and treat close
   candidates as unresolved unless you have other evidence to distinguish them. Use LC
   retention time to locate and distinguish peaks in the LC list. The aligner scores matches
   by mass and available mobility. See the [LC-Image Aligner settings](../../module_docs/align_lc-image/align_lc-image.md).
4. Enter a recognizable **Feature list name** and run the aligner. Open the new list from
   **Feature lists** and find your LC peak by the **ID** you noted. The new list keeps
   the LC rows and can add one imaging feature per imaging file to each row. When several images
   from one file fit an LC row, the aligner keeps the highest-scoring one. The same image can
   still appear in multiple LC rows.

## Review the image and the spectrum together

1. In the aligned row, find the image in the paired imaging file’s column. If the **Images**
   column is hidden, use the **+** button at the top right of the table to show it.
   The thumbnail shows where mzmine detected the feature in that section. To inspect the raw
   signal in the same bounds, find the feature in the source imaging list. Right-click its
   **Images** cell, choose **Show → Image**, set **Data source** to **Raw data** and select **OK**.
2. Return to the feature in the source LC list and open **Show → Most intense MS/MS**.
   Check the source filename, precursor ion and the fragments that support the proposed
   annotation. For a lipid annotated in mzmine, open **Show → Matched lipid signals** to
   inspect the annotated fragments and their source scan. See [Lipid Annotation results](../../module_docs/id_lipid_annotation/lipid-annotation.md#results-and-downstream-review).
3. Search both source lists for other features inside the tolerance windows. Compare their
   candidate adducts, isotope patterns and mobility profiles where available. If one
   pairing is supported, record the image’s measured *m/z* and describe the name as
   an association supported by LC-MS/MS. Include the LC row ID and spectrum’s source file.
   If several LC peaks still fit, compare their areas and retention time ranges. Record the
   candidate LC row IDs with the image’s measured *m/z*, even if they share the same annotation.

### What if the aligned row has no image?

First check that the paired imaging file is present in the new list and that its **Images**
column is visible. Then look for the ion in the source imaging list. If a candidate is
present, compare its measured *m/z* and mobility with the LC values and your tolerances.
Adjust the tolerance only if the differences are consistent with reference ions in your
acquisitions. If you cannot find a candidate in the source list, set an *m/z* window around
the LC feature in the raw image to check whether there is a spatial signal to investigate.
Use the [2D ion image visualizer](../../visualization_modules/intensity_map/intensity_map_visualizer.md#opening-the-visualizers).

## Follow the published sheep-brain example

The study combined HILIC–IMS–MS/MS measurements of a sheep-brain extract with a
MALDI–IMS–MS acquisition of a thin section. In the published aligned row below, look for the
LC chromatograms and mobility traces on the left and the MALDI image on the right. The authors
associated the MALDI feature at *m/z* 762.5992 with protonated `PC 34:0` using LC-MS/MS evidence.
They used mobility to distinguish it from a nearby isotope peak of `PC 34:1` with
a different spatial distribution.
See [Figure 4 in the study supplement](https://static-content.springer.com/esm/art%3A10.1038%2Fs41587-023-01690-2/MediaObjects/41587_2023_1690_MOESM1_ESM.pdf)
and [Box 10 in the published protocol](https://doi.org/10.1038/s41596-024-00996-y).

[![Published aligned feature row showing LC peak shapes and mobility traces, the PC 34:0 annotation, and its matched MALDI ion image.](sheep-brain-pc-34-0-alignment.png)](sheep-brain-pc-34-0-alignment.png)

*Cropped from Figure 1d in the [author manuscript by Schmid et al.](https://escholarship.org/uc/item/6tx1g53v),
published in Nature Biotechnology (2023) under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).*

### Compare two candidate image features using the published tables

Use these exported CSVs in a spreadsheet to check which candidates fall within the
example tolerances. The IDs below come from the protocol exports. Row **1288** above
belongs to the published figure. The LC export contains only the 330 rows with a lipid
annotation, so this exercise can only check annotated LC peaks. Unannotated LC features
inside the same windows would not appear in it.

1. Download and extract the [**Supplementary Data 1** archive (47 MB)](https://static-content.springer.com/esm/art%3A10.1038%2Fs41596-024-00996-y/MediaObjects/41596_2024_996_MOESM2_ESM.zip).
   In `MZmine3_protocol/output_files/`, open the LC table
   `Lipid_annotation/feat_list_lipid-annotation.csv` and the imaging table
   `Procedure-3/feature_list.csv`.
2. Use the `id` column to find LC row **2753** and image rows **144** and **470**.
   For each pair, compare the absolute differences in `mz` and `ion_mobility`.
   Try a **±0.010 Da** mass window, then add a **±0.010 V·s/cm²** window for inverse
   reduced mobility. These windows illustrate the comparison.
3. Check whether a second LC row, **3556**, fits image row **144** within both windows.

| Published row | *m/z* | Inverse reduced mobility (V·s/cm²) |
| --- | ---: | ---: |
| LC 2753, `PC 34:0 [M+H]+` at 6.845 min | 762.59707 | 1.4493 |
| LC 3556, `PC 34:0 [M+H]+` at 7.341 min | 762.59862 | 1.4464 |
| Image 144 | 762.59944 | 1.4534 |
| Image 470 | 762.59113 | 1.4232 |

For LC row 2753, both imaging rows pass the mass window. Image row 144 also passes the
mobility window (difference **0.0041 V·s/cm²**). Row 470 falls outside it (difference
**0.0261 V·s/cm²**). Row 470 is consistent with the M+2 isotope peak of `PC 34:1 [M+H]+`
(about 760.5851 + 2 × 1.00335 ≈ 762.592), which matches the published separation by
mobility. The tables alone do not prove that assignment.

Now look from the image back to the LC peaks. Image row 144 also fits LC row 3556
(differences **0.00082 Da** and **0.0070 V·s/cm²**). Both LC rows carry the annotation
`PC 34:0 [M+H]+`, but compare their size and elution in the `area` and `rt_range` columns:

| LC row | Area | RT range (min) |
| --- | ---: | ---: |
| 2753 | 9.1E5 | 6.608–7.633 |
| 3556 | 2.9E3 | 7.286–7.642 |

Row 3556 has about 0.3 % of the area of row 2753, and its retention time range lies within
the tail of row 2753. Row 2753 is the dominant LC peak consistent with image 144. Row 3556
is a minor late-eluting signal, likely a shoulder or split of the same peak. It would matter
for the image only if it were a different compound, and the imaging acquisition, which has
no chromatographic separation, cannot tell the two apart. Record image **144** at
*m/z* **762.59944** as consistent with the `PC 34:0 [M+H]+` annotation of LC row **2753**,
and note row **3556** as a minor candidate within the same windows.

### Use the raw acquisitions

The files and original batches below are the starting inputs for rerunning the example.
The protocol batches were saved in an older mzmine version and may need adjusting in
mzmine 4.11.

For a native rerun, download the complete `raw/E39c10_100ms_RC2_*.d` LC acquisition
directories and `raw/Imaging/E39c_DHB_pos2.d` from the
[MassIVE file inventory](https://massive.ucsd.edu/ProteoSAFe/dataset_files.jsp?task=dad8dbba680347aa80711ab5200c0c42)
for [CC0 dataset MSV000090328](https://doi.org/10.25345/C5125QF1D).
The imaging directory’s `analysis.tdf_bin` alone is about 17.3 GB. Use a Windows or Linux
installation with [native Bruker TDF support](../../data_conversion.md).
The protocol’s Supplementary Data 1 includes the historical `batch_lipid_annotation.xml`
and `batch_procedure-3.xml` methods for the two feature lists in mzmine 3.5.0. Use the
protocol for those settings and the aligner steps above to review the paired lists.

{{ git_page_authors }}
