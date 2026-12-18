# **Spectral library search**

## **Description**

:material-menu-open: **Feature list methods → Annotation → Search spectra → Spectral library
search** 
or
:material-menu-open: with a right click on one or multiple selected feature rows **Search → Spectral library search**

The spectral library search module can be performed on feature lists, individual features (contained in feature list rows), or single scans. 

Depending on the **MS level** (MS1 or MS2), all corresponding query scans (e.g., extracted from the rows) will be matched against selected spectral libraries that were previously imported.

:material-lightbulb: Preferred ways to import libraries are in this order:

- together with spectral data files in the advanced data import:

    **Raw data methods → Raw data import → MS data (advanced)**

- drag and drop into the main window

- with a dedicated import module: 

    **Raw data methods → Raw data import → Spectral library import** or from **Feature list methods → Annotation → Search spectra → Import spectral libraries.**

### Downloads for open spectral libraries

- MassBank of North America: [download](https://mona.fiehnlab.ucdavis.edu/downloads) (download .json)
- MassBankEU: [download](https://github.com/MassBank/MassBank-data/releases/latest) (download *_NIST.msp)
- GNPS (ALL_GNPS_NO_PROPOGATED): [download](https://external.gnps2.org/gnpslibrary) (download .json)
- MSnLib: [download](https://zenodo.org/records/11163381) (download .mgf)
- GC/EI-HRMS for lipids: [download](https://github.com/gc-hrms-spectra/Database-of-archeological-relevant-compounds) (download .json)

### **Supported library formats**

- *.json: MassBank of North America (MoNA)
- *.json: The Global Natural Product Social Molecular Networking (GNPS) (format from the spectral DB submission module)
- *.mgf: GNPS
- *.msp: MoNA, MassBankEU (NIST compatible), National Institute of Standards and Technology (NIST)
- *.jdx: JCAMP-DX

## My MS/MS spectrum has no library match. What does that mean? {#no-library-match}

A blank library match leaves the feature’s identity open. If mzmine searched its MS/MS
spectrum, none of the references in the selected libraries passed the search criteria.
A row can also be blank when the search had no eligible spectrum for it. You can still
track the LC-MS feature by its measured *m/z* and retention time and compare its peak
area across aligned samples.

1. **Was this spectrum searched?** In the feature table, check **Fragment scans** for the row.
   A blank or zero means the row has no assigned fragment spectrum. If you acquired MS/MS,
   check [scan pairing for DDA](../featdet_ms2_scan_pairing/ms2_scan_pairing.md) or
   [pseudo-spectrum construction for DIA](../filter_diams2/dia_pseudo_ms2_builder.md).

    If the row has scans, right-click it and choose **Show → Most intense MS/MS** to inspect
    an assigned spectrum. The scan count tells you what is attached to the row. The search
    settings determine which spectra mzmine uses. For a whole-list search, right-click the
    list in **Feature lists**, choose **Show feature list summary**, and select the spectral
    library search in the applied methods. Check **Spectral libraries**,
    **MS level filter** and **Merge & select fragment scans**. If the original settings are
    unavailable, right-click the row and choose **Search → Spectral library search** to test
    that row with MS2 and the libraries you intend to use.

2. **If I expected a particular match, does the library contain a suitable reference for that
   ion?** Look up the expected compound in the [selected library’s entries](../tools_spectral_library_to_feature_list/spectral_library_to_feature_list.md#use-case-inspecting-a-spectral-library).
   Check its polarity and adduct. An entry measured as `[M+H]+` has a different precursor
   *m/z* from the same compound measured as `[M+Na]+`. If the library has no comparable
   reference, leave the feature unnamed or search a library that contains that ion. If you
   find a reference for the same ion, compare the precursor masses against **Precursor m/z tolerance** and the fragment
   peaks against **Spectral m/z tolerance**. Even within those tolerances, too few paired
   peaks for **Minimum matched signals** or a score below the **Similarity** cutoff can exclude
   a reference. Check the collision energy if the reference lists it. Differences in
   fragmentation can change which peaks the spectra share.

    If **Advanced** is enabled, also check the optional filters there. A reference outside an
    enabled **Retention time tolerance** or **Retention index tolerance** is excluded. With
    **CCS tolerance** enabled, a reference is excluded whenever the row or the library entry
    has no CCS value, so libraries without ion mobility data return no matches.

## **Parameters**

[![Spectral library search with the weighted cosine similarity controls and Advanced settings expanded in the same window](spectral_library_search.png)](spectral_library_search.png)

#### **Spectral libraries**

The spectral libraries of interest need to be imported before applying spectral library search. 
Either uses all imported spectral libraries or only the selected libraries.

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

#### **Minimum matched signals**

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
