# Markdown template to create online documentation for a processing module

**Download** immediately usable template from [here](https://raw.githubusercontent.com/mzmine/mzmine_documentation/master/docs/contribute_docu_template.md)

To facilitate a consistent contribution to the mzmine online documentation from new users, please refer to the present Markdown template. Changes in the structure are of course allowed, but will have to be justified in the pull request. Remove this top part from the new page and start at **Module name**.

In order not to interrupt the document flow, we encourage the use of admonition boxes insight any point of the document to provide warnings, tips, and side contents in general. A few examples are provided below, while a variety of other options is avaiable [here](https://squidfunk.github.io/mkdocs-material/reference/admonitions/).


!!! danger

    This module is currently under maintenance / deprecated / etc.


!!! warning

    Since mass lists are taken as input by EIC building algorithms, the Mass detection module must be run first
     
    
!!! tip

    A good starting point for 'Parameter #1' is between 0.1 and 0.5.

--- 

REMOVE ALL TEXT ABOVE THIS LINE TO START YOUR OWN MODULE. CHANGE THE RECOMMENDED CITATIONS.


# Module name

:material-menu-open: **Menu1 → Menu2 → Module** 

Provide here a concise description of the module functioning principles and usage. If possible, briefly describe the algorithm(s) employed by the module. If a detailed description of the algorithm functioning is needed, provide it in the [Algorithm](contribute_docu_template.md#algorithm) section). Please cite relevant references in this section using the following box:

## Recommended citations
!!! info

    When using mzmine for your work, please consider citing:<br>
    Schmid R., Heuckeroth S., Korf A., et al. Integrative analysis of multimodal mass spectrometry data in MZmine 3, Nature Biotechnology (2023), doi:10.1038/s41587-023-01690-2.

    When using this modules, please consider citing the corresponding publication(s):<br>
    Schmid, R., Petras, D., Nothias, LF. et al. Ion identity molecular networking for mass spectrometry-based metabolomics in the GNPS environment. Nat Commun 12, 3832 (2021). https://doi.org/10.1038/s41467-021-23953-9

---


## Parameters
[![The Setup button for Extract sample metadata in Import MS data points to the separate settings window with its mapping controls and preview](img/contribute/example_dialog.png)](img/contribute/example_dialog.png)

Show the module's default settings. If a control reveals more settings, show where to open
them and what opens, keeping the examples in the order readers use them.
This example follows the **Setup...** button for [Extract sample metadata](module_docs/io/data-import.md#extract-sample-metadata). The preview extracts the values `M1` and `PA14` from two workshop filenames into the **Sample group** column.

Provide here a concise description of each processing parameter. Where possible, provide default values and/or recommended values to start the tuning from.

#### Parameter #1
Provide here a brief description for Parameter #1. Default values, tunig points, hints...

#### Parameter #2
Provide here a brief description for Parameter #2.

#### Parameter #3 _(Optional)_
Provide here a brief description for Parameter #3. Optional parameters should be labelled as _(Optional)_ following the parameter's name.

---

[//]: # (Use {#tag} for stable links that can be used in any link)
## Algorithm {#algorithm}
Optional: A more detailed description of the algorithm(s) employed by the module can be provided in this section.


---

{{ git_page_authors }}
