---
title: Match LC-MS/MS features to ion images in mzmine
description: Align LC-MS/MS and mass spectrometry imaging feature lists from the same specimen and check whether an LC annotation supports an ion image.
---

# Match LC-MS/MS features to ion images in mzmine

Can the MS/MS spectrum from your LC run help explain an ion image from the same specimen?
Use **LC-Image Aligner** to find imaging features that agree with the LC feature in *m/z*
and, if measured in both acquisitions, ion mobility. Then inspect the LC spectrum for
evidence of the proposed annotation and check whether other LC features fit the image.
The image shows where the ion signal was measured. The fragments used here come from the LC run.

- **Working with your own data?** Start with [paired LC and imaging feature lists](#prepare-one-lc-feature-list-and-an-imaging-feature-list).
- **Want to try the comparison first?** Use the [published sheep-brain tables and figure](#follow-the-published-sheep-brain-example)
  to see how mobility narrows the possible matches. You can do the comparison in a spreadsheet.
  A full rerun from the paired raw acquisitions in mzmine 4.11 remains to be verified.

## Prepare one LC feature list and an imaging feature list

1. Use your specimen records to pair the LC extract with the imaged section. Record the specimen
   ID, source filenames and ionization polarity for each acquisition. Start with a pair that
   can contain the same ion form, for example `[M+H]+` in both acquisitions.
2. Process the LC-MS/MS files and retain the assigned fragment spectra. If you have multiple LC
   injections, align them first so the LC-Image Aligner receives a single LC feature list.
   Open that list, find a peak of interest by *m/z* and retention time, and note its **ID**.
   Right-click its row and choose **Show → Most intense MS/MS** to check that it has an LC spectrum.
   Follow the [LC-MS workflow](../lcmsworkflow/lcms-workflow.md) or the
   [LC ion mobility workflow](../imsworkflow/ion-mobility-data-processing-workflow.md).
3. Process the imaging data and check that its feature table contains ion images from the
   expected file. If you want to distinguish near-isobaric ions by mobility, retain mobility
   information when processing both acquisitions. Follow the [MS imaging workflow](imaging-workflow.md).

Keep both source lists in the same mzmine project so you can select them in the aligner
and return to the original measurements when you review the result.

## Align the LC and imaging features

1. Choose **Feature list methods → Alignment → LC-Image Aligner**. Under **Feature lists**,
   select one processed LC feature list and the corresponding imaging feature list or lists.
2. Set **m/z tolerance** using the differences measured for reference ions present in both
   acquisitions. If both lists have comparable mobility measurements, use the same
   reference ions to set **Mobility tolerance**. Otherwise, search by mass and treat close
   candidates as unresolved unless you have other evidence to distinguish them. Use LC
   retention time to locate and distinguish peaks in the LC list. The aligner scores matches
   by mass and available mobility. See the [LC-Image Aligner settings](../../module_docs/align_lc-image/align_lc-image.md).
3. Enter a recognizable **Feature list name** and run the aligner. Open the new list from
   **Feature lists** and find your LC peak by the **ID** you noted. The new list keeps
   the LC rows and can add one imaging feature per imaging file to each row. When several images
   from one file fit an LC row, the aligner keeps the highest-scoring one. The same image can
   still appear in multiple LC rows.

## Review the image and the spectrum together

1. In the aligned row, look for the paired imaging file’s feature. If the table hides the
   **Images** column, use the **+** button at the top right of the table to show it.
   Right-click the imaging feature’s cell and choose **Show → Image**. If the cell is empty, check the source imaging list
   for a nearby feature and compare its mass and available mobility with the alignment
   windows. If the list has no nearby feature, open the raw imaging file in the
   [2D visualizer](../../visualization_modules/intensity_map/intensity_map_visualizer.md#opening-the-visualizers)
   and set the *m/z* window around the LC feature to inspect the signal directly.
2. Return to the feature in the source LC list and open **Show → Most intense MS/MS**.
   Check the source filename, precursor ion and the fragments that support the proposed
   annotation. For a lipid annotated in mzmine, open **Show → Matched lipid signals** to
   inspect the annotated fragments and their source scan. See [Lipid Annotation results](../../module_docs/id_lipid_annotation/lipid-annotation.md#results-and-downstream-review).
3. Look for nearby candidates in both source lists. Compare their masses, adducts, isotope
   patterns and mobility profiles if available. If the evidence supports one pairing,
   record the LC annotation, its source file and the imaging feature's measured *m/z*.
   If several LC peaks still fit the same image, label the image by its measured *m/z*
   and record the remaining candidate LC matches.

## Follow the published sheep-brain example

The study combined HILIC–IMS–MS/MS measurements of a sheep-brain extract with a
MALDI–IMS–MS acquisition of a thin section. In the published aligned row below, the authors
associated the MALDI feature at *m/z* 762.5992 with protonated `PC 34:0` annotated from the
LC acquisition. An LC injection had a feature at *m/z* 762.5993. The study also shows a nearby
two-carbon-13 isotope peak of `PC 34:1` with a different mobility and spatial distribution.
See [Figure 4 in the study supplement](https://static-content.springer.com/esm/art%3A10.1038%2Fs41587-023-01690-2/MediaObjects/41587_2023_1690_MOESM1_ESM.pdf)
and [Box 10 in the published protocol](https://doi.org/10.1038/s41596-024-00996-y).

[![Published aligned feature row showing LC peak shapes and mobility traces, the PC 34:0 annotation, and its matched MALDI ion image.](sheep-brain-pc-34-0-alignment.png)](sheep-brain-pc-34-0-alignment.png)

*Cropped from Figure 1d in the [author manuscript by Schmid et al.](https://escholarship.org/uc/item/6tx1g53v),
published in Nature Biotechnology (2023) under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).*

### Compare two candidate image features using the published tables

1. Download the protocol’s [**Supplementary Data 1** archive (47 MB)](https://static-content.springer.com/esm/art%3A10.1038%2Fs41596-024-00996-y/MediaObjects/41596_2024_996_MOESM2_ESM.zip).
   Within `MZmine3_protocol/output_files/`, open `Lipid_annotation/feat_list_lipid-annotation.csv`
   and `Procedure-3/feature_list.csv`. These are separate LC and imaging feature lists.
   The protocol exports and the earlier study figure have their own row IDs.
2. Find LC row **2753** and image rows **144** and **470** using the `id` column. Compare their
   `mz` and `ion_mobility` columns. For LC row 2753, `fragment_scans` is 16 and
   `lipid_annotations:lipid_annotations` reads `PC 34:0`.
3. Subtract the LC value from each imaging value and compare the size of the difference
   with the example windows below. Run the comparison first by mass, then by mass and mobility.

| Published row | *m/z* | Inverse reduced mobility (V·s/cm²) |
| --- | ---: | ---: |
| LC 2753, `PC 34:0 [M+H]+` at 6.845 min | 762.59707 | 1.4493 |
| Image 144 | 762.59944 | 1.4534 |
| Image 470 | 762.59113 | 1.4232 |

With an illustrative **±0.010 Da** mass window, both imaging rows are candidates for the
LC row. In mobility, row 144 differs by **0.0041 V·s/cm²** and row 470 by **0.0261 V·s/cm²**.
Adding a **±0.010 V·s/cm²** window therefore keeps row 144 for LC row 2753. Now test LC
row **3556** (*m/z* 762.59862, 1.4464 V·s/cm², 7.341 min) against image row 144. It also
falls within both windows. The LC spectra can help you identify the two chromatographic
peaks in the extract. To assign image 144 to just one of them, you would also need a
measurement from the imaging acquisition that distinguishes the two candidates. With
these tables alone, keep both LC matches for the image at *m/z* 762.59944.

### Use the raw acquisitions

The files and original batches below are the starting inputs for rerunning the example.
Reprocessing the paired raw acquisitions in mzmine 4.11 remains to be verified.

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
