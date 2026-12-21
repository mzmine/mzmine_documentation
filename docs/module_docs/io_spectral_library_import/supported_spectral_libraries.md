# **Supported spectral libraries**

mzmine annotates features by comparing their spectra with reference spectra in spectral libraries.
Libraries come in two forms:

- **Spectral library files** in open formats, such as public libraries from MassBank, GNPS, or
  MSnLib, or your own in-house libraries. Import them into mzmine as described on this page.
- **mzatlas databases**, such as the latest NIST library (NIST26) obtained through
  [mzio.io/nist](https://mzio.io/nist/). They are installed once on your computer or a shared
  folder and do not need to be imported into each project. See
  [mzatlas databases](../tools_mzatlas_databases/mzatlas_databases.md).

## **Search spectral libraries**

| Module | Purpose | Imported library files | mzatlas databases |
| --- | --- | --- | --- |
| [Spectral library search](../id_mzatlas_library_search/mzatlas.md) | Find the identical compound in MS2 and GC-EI-MS data | :material-check: | :material-check: |
| [Analog spectral library search](../id_spectral_library_analog_search/analog-spectral-library-search.md) | Find structurally related compounds across precursor mass shifts | :material-check: | |
| [Spectral library search (legacy)](../id_spectral_library_search/spectral_library_search.md) | Former identity search, kept for existing batches | :material-check: | |
| [Spectral library to feature list](../tools_spectral_library_to_feature_list/spectral_library_to_feature_list.md) | Browse and process library entries in the feature table | :material-check: | |

## **Supported library formats**

| File extension                       | Libraries and sources                                                                                                |
|--------------------------------------|----------------------------------------------------------------------------------------------------------------------|
| *.json                               | MassBank of North America (MoNA), GNPS (format of the spectral library submission), and libraries exported by mzmine |
| *.mgf                                | GNPS, MSnLib, and libraries exported by mzmine                                                                       |
| *.msp (also *.msp_NIST, *.msp_RIKEN) | MoNA, MassBankEU (NIST compatible), NIST, RIKEN                                                                      |
| *.jdx                                | JCAMP-DX                                                                                                             |
| *.mzatlas                            | mzatlas format, mzio.io                                                                                              |
| *.mzatlas.zip                        | mzatlas format, for distribution, mzio.io                                                                            |

## **Downloads for open spectral libraries**

- MassBank of North America: [download](https://mona.fiehnlab.ucdavis.edu/downloads) (download .json)
- MassBankEU: [download](https://github.com/MassBank/MassBank-data/releases/latest) (download *_NIST.msp)
- GNPS (ALL_GNPS_NO_PROPOGATED): [download](https://external.gnps2.org/gnpslibrary) (download .json)
- MSnLib: [download](https://zenodo.org/records/11163381) (download .mgf)
- GC/EI-HRMS for lipids: [download](https://github.com/gc-hrms-spectra/Database-of-archeological-relevant-compounds) (download .json)

:warning: Check the license of each library before you use it. Some open libraries contain spectra
that may not be used commercially.

## **Import spectral libraries**

Import library files once per project. They are then available in all modules that search spectral
libraries. Use one of these ways, in order of preference:

- Together with the MS data files in **Raw data methods → Import MS data**, under
  [Spectral library files](../io/data-import.md#spectral-library-files).
- Drag and drop the library files onto the mzmine main window.
- With the dedicated module **Raw data methods → Spectral libraries → Import spectral library**,
  which is also available as a batch step.
- In the [processing wizard](../../wizard.md#spectral-library-files), under
  **Spectral library files**, which adds the import and the library search to the batch.

Then select the libraries in the **Spectral libraries** parameter of the search module: either all
imported libraries or only selected ones.

## **Build your own spectral libraries**

mzmine can build spectral libraries from your own measurements of reference standards. See the
[library generation workflow](../../workflows/librarygeneration/library_generation.md),
[spectral library generation](../io_spectral_library_export/spectral_library_generation.md), and
[merge spectral libraries](../io_spectral_library_export/merge_libraries.md).

{{ git_page_authors }}
