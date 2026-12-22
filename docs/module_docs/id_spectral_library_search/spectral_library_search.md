# **Spectral library search (legacy)**

!!! warning "Replaced by the new spectral library search"

    This module has been replaced by the new
    [Spectral library search](../id_mzatlas_library_search/mzatlas.md). The new module searches
    imported [spectral libraries](../io_spectral_library_import/supported_spectral_libraries.md)
    from open formats (.mgf, .json, .msp, and more) and
    [mzatlas databases](../tools_mzatlas_databases/mzatlas_databases.md) such as the latest NIST
    library (NIST26) obtained through [mzio.io/nist](https://mzio.io/nist/), all in one run. It ranks all matches by annotation
    quality and handles MS2 and GC-EI-MS data with one setup.

    The legacy module stays available so that existing batches keep working. Use the new
    [Spectral library search](../id_mzatlas_library_search/mzatlas.md) for new workflows.

## **Description**

:material-menu-open: **Feature list methods → Annotation → Search spectra → Spectral library
search (legacy)** 
or
:material-menu-open: with a right click on one or multiple selected feature rows **Search → Spectral library search**

The legacy spectral library search module can be performed on feature lists, individual features (contained in feature list rows), or single scans. 

Depending on the **MS level** (MS1 or MS2), all corresponding query scans (e.g., extracted from the rows) will be matched against selected spectral libraries that were previously imported.

See [supported spectral libraries](../io_spectral_library_import/supported_spectral_libraries.md)
for the supported formats, downloads of open libraries, and how to import them.

## **Parameters**

[![Spectral library search with the weighted cosine similarity controls and Advanced settings expanded in the same window](spectral_library_search.png)](spectral_library_search.png)

#### **Spectral libraries**

The spectral libraries of interest need to be
[imported](../io_spectral_library_import/supported_spectral_libraries.md#import-spectral-libraries)
before applying spectral library search. Either uses all imported spectral libraries or only the
selected libraries.

#### **Merge & select fragment scans**

This parameter controls how fragment spectra are filtered, merged, and selected for downstream analysis 
(see [detailed description](../filter_scan_merge_select/scan_merge_select.md)). Briefly, either choose
preset based spectral merging, input scans without merging, or an advanced setup for more options. 

For spectral library matching mzmine recommends using the representative scans = one for each fragmentation energy and one merged across all.

#### **MS level filter**

Select MS2 for fragment spectra with precursor m/z.

Select MS1 for GC-EI-MS spectra. 

:warning: In case of issues with the scan selection, check how the actual scan numbers are reported in the data files and in mzmine's raw data overview.

#### **Precursor m/z tolerance**

This option is only used for MS level > 1. Here, the library entries are filtered by their precursor m/z reducing the number of spectral-pairs to match. 

The absolute (in m/z) and relative (in ppm) m/z tolerance can be set. The **maximum tolerance** for each precursor is applied. 

Considering that the precursor isolation window is often far greater than the resolution or accuracy of the MS scan, this parameter is often set to higher m/z tolerances. 

Another aspect is the used library, which might contain uncalibrated reference spectra from lower resolution instruments.

[//]: # (TODO Add separate entry on similarity measures)

#### **Spectral m/z tolerance**

This m/z tolerance is used to pair signals in the query and library scans. It 
can be set in absolute (in m/z) and relative (in ppm) m/z tolerance, whereas 
the maximum tolerance for each m/z value is applied. It must be kept in mind, which mass resolutions are achieved 
within the experimental spectra and within the spectral library.

#### **Remove precursor**

:warning: Can be selected only for MS level > 1. 

Depending on the fragmentation method, e.g., collision induced dissociation (CID) or higher-energy collisional dissociation (HCD), the precursor can be detected with different intensities resulting in varying cosine similarities during the library matching. 

Therefore, this option enables the removal of the precursor signal (± 4 Da) prior to the matching. 

#### **Min matched signals**

The query mass list and spectral library entry must contain at least this number of matched (paired) m/z values (+- m/z tolerance). 

Common parameters include 4 signals for smaller molecules and 6 for more confident matches.

:warning: This parameter must be set carefully to not exclude compounds that show less
fragmentation, when using a higher number of matched signals. 

:warning: Choosing a lower number of matched
signals can result in spurious library hits.

#### **Similarity**

Several algorithms can be applied to calculate the similarity of the query and library scans and to filter the resulting library matches. The available algorithms are:

- Weighted cosine similarity,
- Composite cosine identity (e.g., GC-EI-MS; similar to NIST search).

The **Weights**, **Minimum cos similarity**, and **Handle unmatched signals** controls
appear directly below **Similarity** when you select **Weighted cosine similarity**,
as shown in the setup screenshot above. See [spectral similarity measures](spectral-similarity-measures.md)
for how these options affect the comparison.

:material-lightbulb: The **weighted cosine similarity** is used for comparing MS^2^ data, whereas the
**composite cosine identity (e.g., GC-EI-MS; similar to NIST search)** considers the relative intensity of
neighboring signals and is, therefore, applied to MS^1^ spectra from GC-EI-MS.


### **Advanced settings**

Expand and enable **Advanced** below the [similarity controls](#parameters) to configure
retention time, retention index, CCS, isotope matching, and spectrum overlap.

#### **Retention time tolerance**

These option can be used to include these values as further spectral matching identifiers. The maximum allowed retention time difference when comparing the query and library scan. It can be set in absolute (min or sec) or relative (%) values.


:material-lightbulb: This option is intended for in-house libraries or standardized libraries that follow the same acquisition protocol with the same set-up, e.g., column, instrument, and method).

:warning: However, this method will boost false matches and needs strict manual interpretation.


#### **CCS tolerance**

The [collision cross-section (CCS)](../../terminology/ion-mobility-terminology.md#collisional-cross-section) tolerance can be used in a similar way as the retention time tolerance.

Accordingly, the CCS value of a query will be compared with the library entries and the maximum tolerance
can be set in %.

:warning: If the query or library entry was analyzed without ion mobility (no CCS values), no spectrum will be matched.

#### **Retention index tolerance**

This option can be used to exclude library entries that are not sufficiently close in retention index.

#### **Skip library entries without RIs**

This option can be used to exclude library entries that do not have a defined retention index for the selected column type. Otherwise, those library entries can be used to match any row.


#### **^13^C deisotoping**

This option allows to remove potential ^13^C isotope signals in the experimental spectrum before the library search.
It can be enabled when co-isolation of precursor’s ^13^C isotopes is expected during MS2 data acquisition (e.g., isolation window > 1 Da).
Following parameters can be set:

- **m/z tolerance**: Maximum allowed difference between the measured and predicted isotope m/z values. The absolute (in m/z) and relative (in ppm) m/z tolerance can be set, whereas the maximum tolerance for each m/z value is applied.

- **Monotonic shape**: If enabled, the monotonically decreasing height of isotope pattern is required.

- **Maximum charge**: The maximum charge that will be considered for detecting the isotope pattern. For singly charged ions, the ^13^C isotope will be expected +1 whereas for doubly charged ions it will be +0.5 (+1 m/z divided by the charge 2). 

#### **Min matched isotope signals**

This option can be used to set a minimum number of matched ^13^ isotopes signals. It is only useful if the query AND
library entries contain isotope patterns (e.g., in MS^1^ or with wider precursor isolation 
windows). 

The minimum number of matched signals of ^13^C isotopes. 

:warning: It cannot be applied when ^13^C deisotoping is enabled.

#### **Crop spectra to m/z overlap**

This option can be used to consider only the mass range where both the experimental and library spectra exhibit m/z
signals. All other signals are ignored during the matching. For example, if query and library scans were acquired with different
methods, e.g., mass range, fragmentation energy or mode, it can be helpful to crop the spectra to their overlapping m/z range (+ m/z tolerance). 
This is done by using the maximum m/z range where both spectra contain signals. However, this tends to return more false
positive matches. Therefore, we recommend extra curation of the matching results when this option is enabled.



{{ git_page_authors }}
