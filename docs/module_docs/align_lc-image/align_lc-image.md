# **LC-Image Aligner**

## **Description**

:material-menu-open: **Feature list methods → Alignment → LC-Image Aligner**

The aligner takes one (pre-aligned) LC feature list and one or more imaging feature lists. It
creates a new feature list from the LC rows and adds to each LC row the best matching feature
from each imaging file, using *m/z* and, when enabled and available, mobility.
An image can appear in more than one LC row. Use the [LC-MS/MS and ion image
workflow](../../workflows/imagingworkflow/lc-msms-ion-images.md) to inspect the LC fragment
spectrum and competing matches before using an LC annotation to interpret an image.

## **Parameters**

#### **Feature lists**

Select at least two feature lists. The image feature list(s) are aligned to a single (pre-aligned) LC feature list.

#### **m/z tolerance**

The file-to-file tolerance for two features.

#### **m/z weight**

Maximum score for a perfectly matching m/z. Default value is 1.

#### **Mobility tolerance**

_Optional parameter_ 

The file-to-file mobility tolerance. If the files don't contain mobility information, this parameter will be ignored. Default value is 0.01.

#### **Mobility weight**

Maximum score for a perfectly matching mobility. Default value is 1.

#### **Feature list name**

The name of the new feature list. Use {lc} to use the name of the input (LC/DI) feature list.

{{ git_page_authors }}
