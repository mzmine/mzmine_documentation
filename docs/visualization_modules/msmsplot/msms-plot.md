# **MS/MS plot**

## **Description**

:material-menu-open: **Visualization → Raw data → MS/MS scatter plot**

This module provides a colored scatter plot of the MS/MS data. There are 4 options for X and Y axes:
retention time, precursor ion m/z, product ion m/z, neutral loss and 3 options for Z axis (color):
precursor ion intensity, product ion intensity, retention time. The module additionally allows you
to filter ions by their intensities and to perform diagnostic fragmentation filtering. In order to
focus on the values of interest you can highlight specific data points and sort them by color axis.
This tool can be very useful to get an overview of large amounts of MS/MS data by tuning parameters
and filters.

The example plots product m/z against retention time. The tooltip for a fragment at 6.15 min
lists its scan number, precursor and product m/z, neutral loss, charge, and intensities.

[![MS/MS scatter plot colored by precursor intensity, with the selected fragment's tooltip open](img/msms_plot.png)](img/msms_plot.png)

## **Parameters**

#### **Raw data file**

Selection of the raw data file to visualize. Only one file can be selected.

#### **X axis**

Selection of the values for X axis. There are 4 options available: Retention time, Precursor ion
m/z, Product ion m/z, Neutral loss.

#### **Y axis**

Selection of the values for Y axis. Options are the same as for X axis.

#### **Z axis**

Selection of the vales for Z axis. There are 3 options available: Precursor ion intensity, Product
ion intensity, Retention time.

#### **MS level**

MS level of the scans to be plotted.

#### **Retention time**

Retention time range.

#### **Product m/z**

In mzmine 4.11.15, the control labeled **Product m/z** filters scans by precursor m/z.
To select scans containing a particular fragment, use **Diagnostic product ions (m/z)**.

#### **m/z tolerance**

Maximum allowed difference between two m/z values to be considered same.

#### **Intensities filtering**

Optional parameter to filter ions by intensity. There are 3 different ways of filtering:

<ul>
    <li>Number of best fragments - Number of ions with highest intensities from each scan to be visualized.
        <br>For example 5(for each scan 5 ions with highest intensities will be plotted).</li>
    <li>Base peak percent, % - Sets the minimum fragment intensity relative to the base peak of each scan. At 95%, the plot shows fragments at or above 95% of the base peak intensity.</li>
    <li>Intensity threshold - Ions having intensities lower than the given value will not be plotted.
        <br>For example 6.0E6(ions with intensity values lower than 6.0E6 will not be plotted).</li>
</ul>

#### **Diagnostic fragmentation filtering**

Optional parameter for diagnostic fragmentation filtering described below. It has 2 subparameters:
diagnostic product ions and diagnostic neutral loss values. Scans not containing any ion satisfying
each input criterion will not be considered for the visualization.

## **Diagnostic fragmentation filtering**

Due to common structural features, compounds within the same class undergo similar MS/MS
fragmentation and as a result of many identical product ions and/or neutral losses. Diagnostic
fragmentation filter (product ion filter) is a post-acquisition approach to screen LC-MS/MS datasets
for entire classes of both known and unknown natural products. This tool searches all MS/MS spectra
for product ions and/or neutral losses that has defined as being diagnostic for the entire class of
compounds. In other words it screens LC-MS/MS datasets for MS/MS spectra containing production ions
and/or neutral losses that are specific to that class of compounds. The user defines the diagnostic
product ions and/or the diagnostic neutral loss values (Da) to use in the filtering.

The user can also define the minimum diagnostic ion intensity (% base peak) to use in the filtering.
If a recurrent neutral loss occurs, a line pattern in the plot can be observed. If compounds
carrying those diagnostic product ions and/or the neutral loss values are detected the resulting
plot will show their product ion m/z and precusor ion m/z. Additionally, an output file may be
specified that will output the results of the filtering. For a detailed view of diagnostic
fragmentation filtering: <!-- markdown-link-check-disable-next-line -->
[Walsh, Jacob P., et al. "Diagnostic Fragmentation Filtering for the Discovery of New Chaetoglobosins and Cytochalasins." Rapid Communications in Mass Spectrometry (2018)](https://pubmed.ncbi.nlm.nih.gov/30325552/).

## **Functionality**

- Drag from left to right over the plot to zoom in and from right to left to reset the zoom.
- Use the menus beneath the plot to change the axes.
- Hover over a point for details and double-click to open its spectrum.
- Select ![Highlight points](img/highlight_points_btn.png) to set up to two ranges, then choose
  **Apply**. The first range is red and the second is purple. Green marks points in both ranges.
  In the example, the retention time is 2.50–5.50 min and the neutral loss is 150–250 Da.

    [![Highlight dialog and scatter plot with red, purple, and green points](img/msms_plot_highlight.png)](img/msms_plot_highlight.png)

- Select ![Sort with intense points in front](img/sort_z_asc_btn.png) to bring intense points to the front.

    [![The example zoomed into 3.2–6.0 min, with dark, intense points drawn in front](img/msms_plot_sortz_asc.png)](img/msms_plot_sortz_asc.png)

- Select ![Sort with pale points in front](img/sort_z_desc_btn.png) to bring pale points to the front.

    [![The same ranges with pale points drawn in front, obscuring some of the intense points](img/msms_plot_sortz_desc.png)](img/msms_plot_sortz_desc.png)

{{ git_page_authors }}
