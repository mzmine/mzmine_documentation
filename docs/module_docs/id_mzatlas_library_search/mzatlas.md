# **Spectral library search**

## **Description**

:material-menu-open: **Feature list methods → Annotation → Search spectra → Spectral library search**

The spectral library search annotates feature list rows by comparing their spectra with reference
spectra. One module searches two kinds of sources in a single run:

- **Spectral libraries** imported into mzmine from open formats such as .mgf, .json, .msp, and
  .jdx, including public libraries like MassBank, GNPS, MSnLib, and your own in-house libraries.
  See [supported spectral libraries](../io_spectral_library_import/supported_spectral_libraries.md).
- **mzatlas databases** managed as .mzatlas files. These include licensed commercial
  libraries such as the **NIST26** library obtained through [mzio.io/nist](https://mzio.io/nist/).
  See [mzatlas databases](../tools_mzatlas_databases/mzatlas_databases.md).

The same module handles LC-MS/MS fragment spectra (MS2) and GC-EI-MS spectra. By default, it
decides for each feature list which kind of search to run, so one setup works for both. Matches from all
sources are added to the rows together and sorted by their
[annotation quality summary (AQS)](../../terminology/annotations.md#annotation-quality-summary),
so the best match is listed first, whatever library or database it came from.

!!! info "mzatlas databases and the NIST library"

    You can obtain the latest NIST library for use in mzmine through [mzio.io/nist](https://mzio.io/nist/).

!!! note "Replaces the legacy spectral library search"

    This module replaces the former spectral library search, which is still available as
    [Spectral library search (legacy)](../id_spectral_library_search/spectral_library_search.md)
    so that existing batches keep working. Use this module for new workflows. The
    [mzwizard](../../wizard.md) also uses this module.

!!! tip "Find related compounds"

    This module looks for the identical compound. To find structurally related compounds across
    precursor mass shifts, run the
    [analog spectral library search](../id_spectral_library_analog_search/analog-spectral-library-search.md)
    as well.

## **Before you start**

Make the references available that you want to search, then select them in the parameters below:

- Import spectral library files into your project, see
  [import spectral libraries](../io_spectral_library_import/supported_spectral_libraries.md#import-spectral-libraries).
- Install mzatlas databases once on your computer, see
  [install mzatlas databases](../tools_mzatlas_databases/mzatlas_databases.md#install-mzatlas-databases).

For GC-EI-MS data, also run the [retention index calculation](../norm_ri/norm_ri.md) first if you
want to use [retention index checks](#retention-index).

## **Parameters**

[![Spectral library search parameters with mzatlas databases, imported spectral libraries, the Auto cosine identity algorithm, and fragment scan merging](parameters.png)](parameters.png)

#### **Feature lists**

The feature lists to annotate.

#### **mzatlas databases**

Select this option to search [mzatlas databases](../tools_mzatlas_databases/mzatlas_databases.md).
Clear it to search the imported spectral libraries only.

Click the selection button to choose what to search:

[![mzatlas database selection with the Include options, all databases, search groups, and the NIST26 database](mzatlas_db_selection.png)](mzatlas_db_selection.png)

- **ALL: every installed database** _(default)_ searches all installed databases. Databases you
  install later are included automatically.
- **Groups**, such as **ALL_MS2**, search all databases of one kind. The database manager lists the
  search groups of each database.
- **Databases** lets you pick single databases, such as the NIST library.
- **Manage databases** opens the [database manager](../tools_mzatlas_databases/mzatlas_databases.md#manage-mzatlas-databases),
  and **Reload** updates the list after you installed databases.

Each row's spectra are only compared with the selected databases that contain the same kind of
spectra (GC-EI or MS2) and the same polarity.

Two options under **Include** control which spectra are returned:

- **Low resolution MS2** _(on by default)_: also searches low-resolution MS2 spectra of the selected
  databases, for example from ion traps or triple quadrupoles. These matches are less specific
  than accurate-mass matches, but many compounds only have such spectra. If a compound also matches
  an accurate-mass spectrum, that match is kept.
- **Non-commercial** _(off by default)_: also returns spectra from open libraries whose license does
  not allow commercial use (for example CC BY-NC), such as parts of MassBank. Each of these matches
  names its license and contributor. This option does not affect licensed databases such as NIST.

If a selected database is not installed on this computer, the search skips it and shows a
notification.

#### **Spectral libraries**

The imported spectral libraries to search: all imported libraries or only the selected ones.
See [supported spectral libraries](../io_spectral_library_import/supported_spectral_libraries.md)
for formats and how to import them. Selecting no library is fine when mzatlas databases are
selected. If neither libraries nor databases are selected, the module stops with a message.

#### **Algorithm**

The kind of search and its thresholds:

- **Auto: Cosine identity** _(default)_: searches GC-EI-MS spectra (deconvoluted pseudo spectra and
  MS1 scans) as GC-EI and fragment spectra as MS2. Use this unless you need to change the signal
  filters or the GC-EI resolution.
- **GC-EI: Cosine identity**: searches all rows as GC-EI-MS spectra, without precursor m/z.
- **MS2: Cosine identity**: searches all rows as MS2 fragment spectra, using the precursor m/z of
  the row.

All algorithms search for the identical compound. To find structurally related compounds, use the
[analog spectral library search](../id_spectral_library_analog_search/analog-spectral-library-search.md).

The following parameters appear below the selected algorithm:

##### **Minimum matched signals**

The minimum number of signals that must match between a row's spectrum and a library spectrum for
the match to be reported. The default is 3.

##### **Minimum similarity**

The minimum similarity (0–1) of a reported match. Choose a preset or enter a manual value:

- **Strict (0.80)**
- **Default (0.70)**
- **Open (0.60)**
- **Manual**

MS2 matches are scored by the cosine similarity. GC-EI matches are scored by the identity match
factor, which at nominal mass combines the cosine with how well the intensity ratios of
neighboring signals agree (see [spectral similarity measures](../id_spectral_library_search/spectral-similarity-measures.md)).

##### **m/z tolerance**

The tolerance used to match the precursor m/z of MS2 spectra and the fragment signals.

- **Auto** _(default)_ uses tolerances that fit the data: for imported libraries, 0.01 m/z or
  25 ppm for MS2 precursors and fragments, and for GC-EI fragments 0.5 m/z for nominal-mass data or
  libraries and 0.01 m/z otherwise. Each mzatlas database uses its own tolerances.
- **Custom** uses the entered tolerance for all of them.

GC-EI spectra have no precursor m/z, so only the fragment tolerance applies.

##### **GC-EI resolution** (GC-EI: Cosine identity only)

The resolution of the GC-EI data: **Auto** _(default)_, **Nominal mass**, or **High resolution**.
High-resolution data is matched at high resolution against high-resolution libraries.
Nominal-mass libraries such as NIST EI are always matched at nominal mass. Auto decides from the
m/z precision of the GC-EI spectra.

##### **Signal filters** (GC-EI and MS2: Cosine identity only)

Reduce the number of signals in each spectrum before matching, keeping the most intense signals
that make up most of the total intensity. For MS2, the residual precursor signal is removed as
well, because it would match in every comparison. These are the same filters as in
[molecular networking](../group_spectral_net/molecular_networking.md). **Auto: Cosine identity**
uses the default filters for each kind of spectrum.

#### **Merge & select fragment scans**

Controls how the fragment spectra of each row are selected and merged before the search (see
[Merge & select fragment scans](../filter_scan_merge_select/scan_merge_select.md)). The default
uses representative scans: one merged spectrum for each fragmentation energy and one merged
across all energies.

### **Advanced**

Expand and select **Advanced** to use retention index, retention time, and CCS values of the rows
to check and rank matches.

[![Advanced settings of the spectral library search with retention index, retention time, and CCS tolerance](advanced.png)](advanced.png)

#### **Retention index**

_(On by default.)_ Uses the row's retention index (RI) to rank library compounds and, optionally,
to remove compounds outside an RI window. Calculate the row RIs first with the
[retention index calculation](../norm_ri/norm_ri.md) module. Rows without an RI are searched
without RI checks. RI checks apply to GC-EI searches only.

- **RI column class**: the stationary phase class of your GC column. Only library RIs of this class
  are used: **SEMIPOLAR** (semi-standard non-polar, DB-5 type, default), **NONPOLAR** (standard
  non-polar, DB-1 type), or **POLAR** (standard polar, wax type).
- **Rank by RI** _(on by default)_: ranks mzatlas database matches lower when the library RI
  disagrees with the row's RI. No match is removed, and the similarity score does not change.
- **RI penalty weight**: how strongly an RI disagreement lowers a match's rank. The default of 0.02
  ranked the correct compound first most often in tests with NIST26 and other GC-EI libraries.
  0 turns ranking off.
- **Remove matches outside RI window** _(off by default)_: removes library compounds whose measured
  RI differs from the row's RI by more than this value (±). Compounds without a measured library RI
  are kept. Use ±50 or more: smaller windows can remove correct matches.
- **Use predicted library RI** _(on by default)_: for compounds without a measured RI, uses the
  predicted RI of the library for ranking, for example the predicted RIs of the NIST library.
  Predicted values exist for the SEMIPOLAR class only and are never used to remove matches.
- **Require a library RI** _(off by default)_: removes library compounds that have no measured RI
  for the selected column class.

:warning: Removing matches by RI (the RI window or a required library RI) only works with the
**Auto** or **GC-EI** algorithm. With **MS2: Cosine identity**, turn both options off.

#### **Retention time**

_(Off by default.)_ Compares the row's retention time (RT) with the library RT. Matches are ranked
by their RT difference and, optionally, removed when the RT does not match.

- **RT method id**: for mzatlas databases, the RT method whose library retention times are used.
- **RT tolerance**: the maximum difference between the row RT and the library RT. Default 0.1 min.
- **Require RT match** _(off by default)_: removes matches with a library RT outside the tolerance.
  Library spectra without an RT are kept.

:material-lightbulb: RT checks only make sense for libraries acquired with the same chromatographic
method, such as in-house libraries.

:warning: RT checks currently apply to imported spectral libraries only, not to mzatlas databases.

#### **CCS tolerance [%]**

_(Off by default.)_ The maximum relative difference between the row's
[CCS](../../terminology/ion-mobility-terminology.md#collisional-cross-section) and the library CCS.
The default is 5%. Rows without a CCS are not checked, but library spectra without a CCS are not
matched to rows with a CCS.

:warning: CCS checks currently apply to imported spectral libraries only, not to mzatlas databases.

## **Results**

Matches are added to the rows as spectral library matches and appear in the feature table. Each
row's matches are sorted by annotation quality, best first. See
[annotations](../../terminology/annotations.md#spectral-library-matches) for how to review matches
and the [annotation quality summary](../../terminology/annotations.md#annotation-quality-summary)
for how they are scored.

{{ git_page_authors }}
