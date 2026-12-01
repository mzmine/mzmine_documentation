---
title: Match LC-MS/MS features to ion images in mzmine
description: Align LC-MS/MS and mass spectrometry imaging feature lists from the same specimen and check whether an LC annotation supports an ion image.
---

# Match LC-MS/MS features to ion images in mzmine

When you have an LC-MS/MS run and a mass spectrometry image from the same specimen, use
**LC-Image Aligner** to put the LC peak, its fragment spectrum and the corresponding ion
image in one feature list. The imaging acquisition shows where the ion was detected. The
LC-MS/MS acquisition supplies the fragment evidence you can use to interpret that image.

The published sheep-brain example shows why you should check the pairing before transferring
a lipid annotation to an image. Protonated `PC 34:0` and a two-carbon-13 isotope peak of
`PC 34:1` have nearly the same *m/z*. Ion mobility resolves the two signals and reveals a
different spatial distribution for each. [Published protocol, Box 10](https://doi.org/10.1038/s41596-024-00996-y)

## Prepare one LC feature list and an imaging feature list

1. Use your specimen records to pair the LC extract with the imaged section. Record the LC
   and imaging filenames, specimen ID and acquisition polarity. Compare features that could
   represent the same ion form, such as the protonated molecule in both acquisitions.
2. Process the LC-MS/MS files and retain the assigned fragment spectra. If you have multiple
   LC injections, use the final aligned LC list. Verify that a feature of interest has a
   chromatographic peak and an assigned spectrum. [LC-MS workflow](../lcmsworkflow/lcms-workflow.md) ·
   [LC with ion mobility](../imsworkflow/ion-mobility-data-processing-workflow.md)
3. Process each imaging acquisition into a feature list with ion images. If you plan to use
   ion mobility to tell nearby ions apart, retain and resolve mobility in both lists. A
   mass-only image can include more than one ion in the same mass window. [MS imaging workflow](imaging-workflow.md)

## Align the LC and imaging features

1. Choose **Feature list methods → Alignment → LC-Image Aligner**. Under **Feature lists**,
   select one processed LC feature list and the corresponding imaging feature list or lists.
2. Set the *m/z* tolerance using mass differences observed for reference ions across the
   two acquisitions. If both lists have comparable mobility values, enable **Mobility
   tolerance** and choose the window from those measurements. The aligner compares *m/z*
   and, when enabled and available, mobility. LC retention time stays with the LC feature.
3. Give the output a recognizable **Feature list name** and run the aligner. Open the new
   list in **Feature lists**. It starts with the LC rows and adds the best eligible imaging
   feature per imaging file to each LC row. An imaging feature can appear in more than one
   LC row when each row meets the tolerances. [LC-Image Aligner parameters](../../module_docs/align_lc-image/align_lc-image.md)

## Review the image and the spectrum together

Find your LC feature in the aligned list by *m/z* and retention time. Inspect the **Images**
column for the paired imaging file. Open the same feature in the source LC list, right-click
the row and choose **Show → Most intense MS/MS**. Verify the source filename in the spectrum
view, the precursor ion and the fragments that support the proposed annotation. For a lipid
annotated in mzmine, you can also inspect **Show → Matched lipid signals** in the source LC
list. [Lipid Annotation results](../../module_docs/id_lipid_annotation/lipid-annotation.md#results-and-downstream-review)

Compare the LC and imaging feature masses, then inspect their mobility profiles if available.
If several LC peaks fit the same image, review each peak, its adduct and isotope pattern, and
any evidence that distinguishes the candidates. With unresolved alternatives, report the
image by its measured *m/z* and record the candidate LC matches. An LC row with an empty
image cell has no accepted image under the chosen tolerances. Check for a signal in the
original image before deciding whether the imaging acquisition detected it.

## Follow the published sheep-brain example

The study combined HILIC–IMS–MS/MS measurements of a sheep-brain extract with a
MALDI–IMS–MS acquisition of a thin section. In the published aligned row below, the authors
associated the MALDI feature at *m/z* 762.5992 with protonated `PC 34:0` annotated from the
LC acquisition. An LC injection had a feature at *m/z* 762.5993. The study supplement shows
the corresponding mobility-resolved image and a second distribution from the nearby
two-carbon-13 isotope peak of `PC 34:1`. [Study supplement, Fig. 4](https://static-content.springer.com/esm/art%3A10.1038%2Fs41587-023-01690-2/MediaObjects/41587_2023_1690_MOESM1_ESM.pdf)

[![Published aligned feature row showing LC peak shapes and mobility traces, the PC 34:0 annotation, and its matched MALDI ion image.](sheep-brain-pc-34-0-alignment.png)](sheep-brain-pc-34-0-alignment.png)

*Cropped from Schmid et al., Nature Biotechnology (2023), Fig. 1d. [Author manuscript](https://escholarship.org/uc/item/6tx1g53v) · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).*

### Compare two candidate image features using the published tables

1. Download the protocol’s **Supplementary Data 1** archive (47 MB). Within
   `MZmine3_protocol/output_files/`, open `Lipid_annotation/feat_list_lipid-annotation.csv`
   and `Procedure-3/feature_list.csv`. These are separate LC and imaging feature lists.
   The protocol exports and the earlier study figure have their own row IDs. [Protocol archive](https://static-content.springer.com/esm/art%3A10.1038%2Fs41596-024-00996-y/MediaObjects/41596_2024_996_MOESM2_ESM.zip)
2. Find LC row **2753** and image rows **144** and **470** using the `id` column. Compare their
   `mz` and `ion_mobility` columns. For LC row 2753, `fragment_scans` is 16 and
   `lipid_annotations:lipid_annotations` reads `PC 34:0`.

| Published row | *m/z* | Inverse reduced mobility (V·s/cm²) |
| --- | ---: | ---: |
| LC 2753, `PC 34:0 [M+H]+` at 6.845 min | 762.59707 | 1.4493 |
| Image 144 | 762.59944 | 1.4534 |
| Image 470 | 762.59113 | 1.4232 |

With an illustrative **±0.010 Da** mass window, both imaging rows are candidates for the
LC row. Adding an illustrative mobility window of **±0.010 V·s/cm²** retains row 144 and
excludes row 470 in this table comparison. An image can still match multiple LC features.
For example, LC row **3556** (*m/z* 762.59862,
1.4464 V·s/cm², 7.341 min) also lies within both windows of image row 144. Inspect both
LC peaks and their fragment spectra before attributing the image to a single
chromatographic feature. [Published protocol, Box 10](https://doi.org/10.1038/s41596-024-00996-y)

### Use the raw acquisitions

The comparisons above can be reproduced from the published tables. Reprocessing the paired
raw acquisitions in mzmine 4.11 remains to be verified.

For a native rerun, download the complete `raw/E39c10_100ms_RC2_*.d` LC acquisition
directories and `raw/Imaging/E39c_DHB_pos2.d` from MassIVE accession **MSV000090328**.
The imaging directory’s `analysis.tdf_bin` alone is about 17.3 GB. Use a Windows or Linux
installation that supports native Bruker TDF. The protocol’s Supplementary Data 1 includes
the historical `batch_lipid_annotation.xml` and `batch_procedure-3.xml` methods for the
two feature lists in mzmine 3.5.0. Use the protocol for those settings and the aligner
steps above to review the paired lists. [CC0 dataset](https://doi.org/10.25345/C5125QF1D) ·
[File inventory](https://massive.ucsd.edu/ProteoSAFe/dataset_files.jsp?task=dad8dbba680347aa80711ab5200c0c42) ·
[Supported formats](../../data_conversion.md)

{{ git_page_authors }}
