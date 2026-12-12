# Reporting

:material-menu-open: **Batch mode → Other → Tools → Reporting**

The module can also be found with the module **Quick search** (**Tools → Quick search**, ++ctrl+f++
or double ++shift++).

Creates a formatted feature report of a feature list as a **PDF** and an **HTML** document. The
report is meant to be handed to collaborators or customers, e.g., in a service lab: it starts with a
cover page containing information on the author, the customer and the order, followed by a summary
table of all features, one evidence page per feature (chromatograms, spectra, annotations and
structures) and, optionally, the processing parameters of every step that was applied to the
feature list.

Add the module as the last step of a [batch](../../workflows/batch_processing/batch-processing.md)
to automatically create a report for every processed dataset.

!!! warning

    The report contains **every row of the feature list**, and every row gets its own evidence page.
    Reduce the feature list to the features of interest before reporting, e.g., with the
    [feature list rows filter](../feature_list_row_filter/feature_list_rows_filter.md).

## Report content

The report type **Aligned feature report** (currently the only report type) contains the following
sections.

### Cover page

- **Report title** and the logo of the author in the page header.
- **Free text**, e.g., a greeting or a description of the methods.
- **Customer** and **Order** information. Fields that are left empty are not printed.

### Summary table _(Optional)_

One line per feature list row with ID, *m/z*, RT, CCS, height, area, compound name and identifier
(internal ID) of the preferred annotation. Height and area are the maximum height and area of the row
across all samples.

### Feature evidence pages _(Optional)_

One section per feature list row titled with the row ID, *m/z*, RT and, for ion mobility data, the
CCS. Each section contains:

- **Compound summary** of the preferred annotation (exact mass, *m/z* error in Da and ppm, name,
  formula, internal ID, CAS, database and library entry ID) and its molecular structure, if
  available. Rows without annotation show ID, *m/z*, RT and CCS and are marked as "Not annotated".
- The list of samples in which the feature was detected.
- Numbered figures, if the respective data is available:

| Figure | Shown when |
|---|---|
| EICs (lines) and resolved features (areas) of all samples | always (requires an RT range) |
| Mobilograms (EIMs) of all samples | the feature was detected in ion mobility data |
| Box plot of the feature **area** grouped by the selected metadata column | the metadata column exists and the row was detected in more than one sample |
| MS1 spectrum with the isotope pattern (or the feature *m/z*) highlighted | an isotope pattern or a representative MS1 scan is available |
| Mirror plot of the best spectral library match | the preferred annotation is a spectral library match |
| Most intense MS2 spectrum | the preferred annotation is **not** a spectral library match (shows "No MS2 data available" without MS2) |
| Matched lipid signals | the preferred annotation is a lipid annotation |
| Normalized overlay of the correlated UV/DAD trace and the MS feature | the feature was [correlated with other detector data](../uv/uv_ms_other_aligner/uv_ms_other_aligner.md) |

### Processing parameters _(Optional)_

Lists every processing step that was applied to the feature list together with all of its parameter
values. This makes the report self-contained and traceable.

## Output

For a **Report file** `C:\reports\my_report.pdf`, the module writes:

- `C:\reports\my_report.pdf`: the PDF report.
- `C:\reports\my_report_html\my_report.html`: the same report as an HTML page. Images are stored next
  to the HTML file.

The `.pdf` extension is added automatically and missing folders are created. Existing files are
overwritten.

!!! warning

    Each selected feature list is reported to the same **Report file**. If multiple feature lists
    are selected, the reports overwrite each other and only one report remains. Select a single
    feature list per reporting step.

---

## Parameters

#### Feature lists

The feature list to report on. Select a single feature list (see the warning above).

#### Report file

The PDF file to write. The HTML version is written to a folder next to it, see [Output](#output).

#### Report title

Title shown in the page header of the report. Default is `Feature report`.

#### Author

Information on the company or institute that created the report:

- **Company/Institute**: name of your company or institute.
- **Author contact**: free text with your name, job title, company, address and email or phone
  number.
- **Logo**: image file (`.jpg`, `.png` or `.svg`) that is shown in the page header of the report.

#### Customer

Information on the customer: **Customer name**, **Customer department**, **Customer address**,
**Customer project reference** and **Customer cost center**. Empty fields are omitted from the
cover page.

#### Order

Information on the order: **Order number**, **Order request date**, **Order finished date**,
**Order sample IDs** and **Order description**. All fields are free text, so dates can be entered in
any format. Empty fields are omitted from the cover page.

!!! tip

    The **Author**, **Customer** and **Order** dialogs support parameter presets. Save your author
    information or recurring customers as a preset to reuse them in the next report.

#### Free text

Additional text shown on the cover page, e.g., a greeting or a short description of the sample
preparation and the analytical method.

#### Style

Controls the appearance of the figures in the report:

- **Chart theme**: fonts, colors and axis styling of all charts in the report.
- **Molecular structures**: rendering options of the molecular structures. Structures are rendered
  at a higher zoom than in the mzmine user interface to account for the higher resolution of the
  report.

#### Include processing parameters

If enabled (default, recommended), the processing parameters of every step that was applied to the
feature list are appended to the end of the report.

#### Report type

The type of report to create. Currently, only the **Aligned feature report** is available. It has
the following options:

- **Include summary table**: adds the [summary table](#summary-table-optional). Default: enabled.
- **Include evidence**: adds one [evidence page](#feature-evidence-pages-optional) per feature list
  row. Default: enabled.
- **Metadata grouping (Boxplot)**: the [project metadata](../project_metadata/project_metadata.md)
  column used to group the samples in the box plot. Default: `mzmine_sample_type`. If the column
  does not exist in the project metadata, the box plot is omitted.

---

{{ git_page_authors }}
