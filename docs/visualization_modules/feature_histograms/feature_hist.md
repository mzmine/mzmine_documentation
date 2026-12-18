# Feature histograms

:material-menu-open: **Visualization → Feature list → Feature histograms**

Use this plot to see the distribution of a numeric feature value. Each bar counts feature values
within one interval. In an aligned list, a row can contribute a value from each sample where that
feature has the selected value.

1. Select the feature list and open **Feature histograms**.
2. In **Data type**, select a numeric field available in the list, such as **RT** (retention time),
   **m/z**, **Height**, or **Area**.
3. Open **Histogram** below the plot to adjust the **bin width**. Use **Ranges** to set axis limits.

## Example histograms

These plots use a list of 4,242 chromatograms detected in a public workshop LC-MS run. The
**RT** view shows the most features in the first minute and a smaller group near 8.4 minutes.

[![Retention-time histogram with the RT data type selected and bin-width settings open](feature-retention-time-current.png)](feature-retention-time-current.png)

The **m/z** view plots the same list. The most populated bins are near m/z 300.

[![Feature m/z histogram with the m/z data type selected and bin-width settings open](feature-mz-current.png)](feature-mz-current.png)

{{ git_page_authors }}
