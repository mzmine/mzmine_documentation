# Lipid Annotation Quality Control Dashboard

## Description

Use the **Lipid dashboard** to review lipid candidates in an annotated feature list. Select a row
to compare its quality scores, fragment evidence, isotope pattern and retention behavior. Use the
summary and Kendrick plots to decide which rows to inspect first.

![Lipid dashboard with the summary, Kendrick plot, quality cards, retention trends, MS/MS spectrum and isotope pattern above the feature table.](lipid_qc_dashboard.png)

## Open the dashboard

1. Run **Lipid Annotation** on the feature list you want to review.
2. In the main window’s **Feature lists** pane, right-click that list and choose
   **Show lipid dashboard**. You can also open **Visualization → Feature list → Lipids →
   Lipid dashboard** and select the list.

Follow the [two plasma examples](../../workflows/lipidomics/lc-msms-lipidomics.md#review-the-two-lipids)
to see which fragments support a molecular-species annotation and which support a species-level
annotation.

## Typical Review Workflow

1. **Choose a row.** For a known feature, enter its **ID** in the table filter at the bottom and
   select the row. To explore a class, click its bar in **Lipid annotation summary**, then
   click a point in the **Kendrick mass plot**. The same row is selected in the table.
2. **Check which candidate you are reviewing.** In **Lipid annotation quality**, read the
   annotation and adduct on the first annotation card, then check its mass error, MS2 diagnostics
   and competing candidates. Read any warnings above the cards. A card titled **Potentially
   missed annotation** proposes a candidate that is not yet in the feature list. A missing ion identity means there is no independent adduct assignment
   from ion identity networking to cross-check. The lipid annotation can still specify an adduct.
3. **Decide what the fragments support.** In **Matched lipid signals**, distinguish class or
   headgroup fragments from chain-specific fragments and neutral losses. To check the exact scan
   number or compare spectra for competing candidates, right-click the row and choose
   **Show → Matched lipid signals**. The separate view lists the scan number under
   **Raw data information**.
4. **Cross-check the precursor and chromatography.** Compare the measured and theoretical isotope
   patterns for the proposed ion. For LC data, check how the feature elutes relative to related
   candidates of the same class. Use these checks alongside the MS/MS evidence when choosing the
   annotation level to report.
5. **Review flags or edit annotations if needed.** In the Kendrick pane, open
   **Annotation review mode** and select a mode to find rows to investigate. Check the evidence
   for each candidate before applying an action that edits the feature list.

## What You Can See

### Lipid Annotation Summary

Expand **Summary filters** to change **Group by** from **Lipid subclass** to **Lipid main
class** or **Lipid category**. Under **Count mode**, **Rows** counts each annotated feature
once using its preferred lipid match. **Unique annotations** counts distinct annotations across
rows. **Preferred level** changes how labels are shown in this dashboard. The fragments in the
matched spectra determine the level you can report.

If you expected more annotated rows, [follow the plasma example to see how the quality
cutoff affects the count](../../workflows/lipidomics/lc-msms-lipidomics.md#few-lipid-annotations).

Click one or more bars to select those groups, and click a bar again to deselect it. The Kendrick
plot colors the rows of the selected groups and shows all other rows in gray. The feature table
is sorted by preferred annotation but still lists all rows. To remove the selection, use
**Summary filters → Clear filter**. Use the table’s own filters to restrict the rows shown there.

### Kendrick Mass Plot

The plot shows *m/z* against Kendrick mass defect (CH₂). Point size indicates intensity, and
the color scale shows retention time when viewing a single group or the full plot. Click a point
to select its row.

Expand **Annotation review mode** and choose **Potentially false positive** or
**Potentially false negative**. Select a candidate in the outlier list to jump to its row. A
false-positive flag can reflect weak quality or elution-order scores. A false-negative flag
proposes an annotation for a row that may have been missed. Treat both as candidates for
spectrum review. Set **Mode** to **None** to close the list.

![Kendrick review mode with potentially false-positive rows listed in a separate window.](Potentially_False_Positives.png)

### Lipid Annotation Quality

Each card shows the MS1 mass accuracy, MS2 diagnostics, ion-identity agreement, isotope fit,
interference with other candidates and, for LC data, elution order. The preferred candidate
appears first. Scroll to compare alternatives, especially when candidates have the same exact
mass or similar scores. Read the detail under a score bar to see the basis for that component.

Above the cards, the pane shows warnings when something needs a closer look:

- **Potential interference** from other annotations in the same row
- **Potential false positive**, with the reason
- **Potential isomer tie** when two candidates have the same overall quality score
- **Potential false negative**, followed by a card for the possibly missed annotation

The [Lipid Annotation parameters](../../module_docs/id_lipid_annotation/lipid-annotation.md#parameters)
explain what goes into the overall score and how it controls which annotations are retained.

### Retention Time Analysis

For LC data, expand **Retention time analysis options** and choose **ECN carbon trend**,
**DBE trend** or **Combined C+DBE trends**. In reversed-phase LC, use the carbon trend to
compare lipids within the same class at fixed double bond equivalents (DBE), or use the DBE
trend at a fixed total carbon count. **Show all lipids of selected class** broadens the view
in either single-trend mode. Click a point to inspect that row. The [ECN plots reference](../ecn_plots/ecn_plots.md)
describes the carbon trend in more detail. Direct infusion and imaging analyses have no
chromatographic retention trend.

### Matched Lipid Signals

The pane highlights the matched fragments for the row’s preferred lipid match. When no lipid
match is set as preferred, mzmine uses the first lipid match in the row. When that match has
no fragment evidence or the row has no lipid annotation, the pane shows the assigned MS/MS
spectrum with the highest total ion current, if available.

### Isotope Pattern

Compare the measured isotope envelope with the theoretical envelope for the candidate ion.
Check the positions and relative intensities of the isotope peaks. An isotope fit supports
the proposed precursor formula and adduct. Use MS/MS to decide which chain details to report.

### Feature Table

The table at the bottom accepts an **ID**, *m/z* or retention-time filter. Use it to select the
feature you want, or clear its filters to explore from the plots. Use the standard
[feature list controls](../../module_docs/lc-ms_featdet/featdet_results/featdet_results.md#feature-list-filters)
to show annotation, adduct, formula and quality-score columns.

## Edit annotations after review

| Control | Effect on the feature list |
| --- | --- |
| **Delete annotation** on a card | Removes that candidate from the selected row after confirmation. |
| **Add annotation** on a potentially missed candidate | Adds that candidate to the selected row. |
| **Same annotation rows** | The row numbers let you compare features sharing the annotation. **Delete selected** clears all lipid annotations on the selected row. **Delete others** clears all lipid annotations on the other rows in that group, including any alternative candidates on those rows. |
| **Annotation actions → Remove multi-row annotations** | Opens [Lipid annotation multi-row cleanup](../../module_docs/id_lipid_annotation/lipid-annotation.md#lipid-annotation-cleanup) to review the rules and retention-time scope before applying them to the list. |
| **Annotation actions → Set preferred annotation level (global)** | Opens the module for setting the [preferred lipid annotation level](../../module_docs/id_lipid_annotation/lipid-annotation.md#set-lipid-annotation-level) across the feature list. |

## Related Pages

- [Analyze LC-MS/MS lipidomics data in mzmine](../../workflows/lipidomics/lc-msms-lipidomics.md)
- [Lipid annotation](../../module_docs/id_lipid_annotation/lipid-annotation.md)
- [Lipid annotation summary](../lipid_annotation_summary/lipid_annotation_summary.md)
- [ECN plots](../ecn_plots/ecn_plots.md)
