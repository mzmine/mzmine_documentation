# Feature list plots

## Scatter plot

:material-menu-open: **Visualization → Feature list → Scatter plot**

Select an aligned feature list to compare feature areas between two raw data files. Select one
sample in **Axis X** and a second sample in **Axis Y**. Each point compares the area of one feature
row across the two files. Change **Fold (x)** to set the fold-change guides around the equality
line. Use **Search** to find features by name, m/z, or retention time.

The historical example below shows feature areas on logarithmic axes, with guides for equal,
two-fold higher, and two-fold lower areas.

![Historical scatter plot comparing feature areas in two samples against fold-change guides](historical-feature-area-scatter.png)

## Correlated features $\Delta$m/z histogram

:material-menu-open: **Visualization → Feature list → Correlated features Δ m/z histogram**

Use this histogram to find recurring m/z differences between grouped features with similar
chromatographic shapes. Start with a feature list from
[metaCorrelate feature grouping](../../module_docs/id_ion_networking/metacorr/metacorr.md)
with **Keep extended stats** enabled.

![Correlated features delta m/z histogram setup with m/z and retention time limits, correlation threshold, and bin width](correlated-features-mz-setup.png)

- **m/z** and optional **Retention time** restrict the features used in the comparison.
- **Minimum Pearson correlation** sets the minimum shape correlation for inclusion.
- **Limit delta to m/z** keeps differences below the m/z of the smaller feature in each pair.
- **m/z bin width** sets the width of the intervals used to count differences.
- **Append to file** writes the measured differences to a CSV file.

Open **Gaussian fit** below the histogram to fit a distribution over a selected m/z difference
range.

## Correlation coefficient histogram

:material-menu-open: **Visualization → Feature list → Correlation coefficient histogram (grouped feature shapes)**

Use the grouped feature list with **Keep extended stats** enabled to view the Pearson correlation
values. mzmine shows separate histograms for pairs in the same ion identity network and other
correlated pairs. The **m/z bin width** field in the setup controls the starting bin width for the
Pearson correlation values.

![Historical example of a Pearson correlation histogram for pairs without a shared ion identity network](cor-coef-hist.png)

## Feature intensity plot

:material-menu-open: **Visualization → Feature list → Feature intensity plot**

Compare selected features across individual raw data files.

1. Under **Feature lists**, select the feature list containing the rows you want to compare.
2. Under **Raw data files**, select the files to display along the x-axis.
3. Set **Y axis value** to **Peak height**, **Peak area**, or **Peak retention time**.
4. Use **Add** in the **Peaks** section to select the feature rows to plot.

![Feature intensity plot setup with feature list, raw data files, axis settings, and peak selection](feature-intensity-setup.png)

The historical example below compares the peak areas of three features across three raw data
files. For comparisons by sample metadata group, see the box plots in the
[feature table](../../module_docs/lc-ms_featdet/featdet_results/featdet_results.md).

![Historical peak area comparison of three feature rows across three raw data files](historical-feature-areas-by-file.png)

{{ git_page_authors }}
