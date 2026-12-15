# Feature list plots

## Scatter plot

:material-menu-open: **Visualization → Feature list → Scatter plot**

Select an aligned feature list to compare feature areas between two raw data files. Select one
sample in **Axis X** and a second sample in **Axis Y**. Each point compares the area of one feature
row across the two files. Change **Fold (x)** to set the fold-change guides around the equality
line. The summary above the plot reports the number of displayed features and the percentage
within the fold-change guides. Use **Search** to find features by name, m/z, or retention time.

In this example, 43% of the 4,940 displayed points fall between the two-fold guides.
The vertical and horizontal bands near the axes are features without a positive area in
one of the two runs. To show them on a logarithmic scale, mzmine substitutes half the
smallest positive area for the missing or zero value.

[![Scatter plot with feature areas from two runs, fold-change guides, and search and axis controls](feature-scatter-current.png)](feature-scatter-current.png)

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

In this NIST plasma reference material example, the left panel shows absolute m/z differences.
The right panel shows signed differences between ion m/z and the neutral masses inferred from
ion identities.

[![Correlated features delta m/z histograms for ion-pair differences and differences relative to neutral mass](correlation-delta-current.png)](correlation-delta-current.png)

## Correlation coefficient histogram

:material-menu-open: **Visualization → Feature list → Correlation coefficient histogram (grouped feature shapes)**

Use the grouped feature list with **Keep extended stats** enabled to view the Pearson correlation
values. mzmine shows separate histograms for pairs in the same ion identity network and other
correlated pairs. The **m/z bin width** field in the setup controls the starting bin width for the
Pearson correlation values.

In the same example, the left panel contains 11,560 shape correlations for pairs outside a
shared ion identity network. The right panel shows 249 correlations within a shared network.
Both distributions concentrate near a Pearson r of 1.

[![Pearson correlation histograms for other correlated pairs and pairs in a shared ion identity network](correlation-pearson-current.png)](correlation-pearson-current.png)

## Feature intensity plot

:material-menu-open: **Visualization → Feature list → Feature intensity plot**

Compare selected features across individual raw data files.

1. Under **Feature lists**, select the feature list containing the rows you want to compare.
2. Under **Raw data files**, select the files to display along the x-axis.
3. Set **Y axis value** to **Peak height**, **Peak area**, or **Peak retention time**.
4. Use **Add** in the **Peaks** section to select the feature rows to plot.

![Feature intensity plot setup with feature list, raw data files, axis settings, and peak selection](feature-intensity-setup.png)

The example follows three features detected in all three runs. Each feature reaches its
largest area in a different run. Use the legend to match each line to a row ID, m/z, and
retention time.

[![Peak areas of three features, each with a maximum in a different run](feature-intensity-current.png)](feature-intensity-current.png)

For comparisons by sample metadata group in current mzmine, choose a metadata column in the
height or area box plots in the [feature table](../../module_docs/lc-ms_featdet/featdet_results/featdet_results.md).
The historical example below shows how an earlier version plotted peak heights and their
variability across three culture groups.

[![Historical grouped peak height plot showing three feature rows and error bars across three culture groups](intensity_error.png)](intensity_error.png)

{{ git_page_authors }}
