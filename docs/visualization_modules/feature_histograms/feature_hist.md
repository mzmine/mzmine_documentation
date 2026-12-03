# Feature histograms

:material-menu-open: **Visualization → Feature list → Feature histograms**

Use this plot to see the distribution of a numeric feature value. Each bar counts feature values
within one interval. In an aligned list, a row can contribute a value from each sample where that
feature has the selected value.

1. Select the feature list and open **Feature histograms**.
2. In **Data type**, select a numeric field available in the list, such as **RT** (retention time),
   **m/z**, **Height**, or **Area**.
3. Open **Histogram** below the plot to adjust the **bin width**. Use **Ranges** to set axis limits.

## Historical example charts

These examples show the original feature distributions from an older mzmine release. The retention
time histogram has its tallest bar near 17 minutes.

![Historical retention time histogram with the tallest bar near 17 minutes](historical-retention-time-histogram.png)

The m/z histogram spans approximately 350 to 1400 m/z, with most features in the lower part of
that range.

![Historical feature m/z histogram with fewer features at higher m/z](historical-mz-histogram.png)

{{ git_page_authors }}
