## **Chromatogram plot**

### **Description**

:material-menu-open: **Visualization → Raw data → TIC/XIC visualizer**

Select several files in **MS data files** to compare their chromatograms in one plot. The
x-axis shows retention time and the y-axis shows signal intensity. To keep the plot visible
while you work in the main window, right-click the **TIC Visualizer** tab and choose
**Open in new window**.

[![Two selected files in the main window and their overlaid total ion chromatograms in a separate TIC Visualizer window](TIC_double_plot.png)](TIC_double_plot.png)

### **Parameters**

#### **Raw data files**

List of raw data files to display in the TIC visualizer.

#### **MS level**

Scan level (MS1,MS2,... ,MSn) to display in the plot.

#### **Plot type**

TIC or base peak

#### **Retention time**

Retention time (x-axis) range.

#### **m/z range**

Range of m/z values. If this range does not include the entire scan m/z range, the resulting visualizer is XIC type.

#### **Selected peaks**

List of chromatographic peaks to display in the TIC visualizer. This option is available only if a peak list related to the selected raw data file exists in the current project.

## **MS spectrum**

:material-menu-open: **Visualization → MS spectrum**

Displays all the ions from a selected scan. Can be used to explore mass spectrum outside of raw data overview.
**Only one** raw file can be chosen.

It shows a plot of two dimensions, where X axis corresponds to m/z value and Y axis is the intensity of the ion signal.

### **Parameters**

#### **Scan number**

Choose the scan to visualize

## **2D visualizer**

:material-menu-open: **Visualization → Raw data → 2D visualizer**

Shows raw data as a flat, color-coded intensity map, e.g. retention time and m/z. See
[2D and 3D visualizer](../intensity_map/intensity_map_visualizer.md).

## **3D visualizer**

:material-menu-open: **Visualization → Raw data → 3D visualizer**

Shows raw data as a three-dimensional relief with the intensity as height. See
[2D and 3D visualizer](../intensity_map/intensity_map_visualizer.md).

## **Scan histogram**

### **Description**

:material-menu-open: **Visualization → Raw data → Scan histograms**

This module creates histograms from signals across the selected scans. For an m/z histogram, each
bar shows how many signals fall in that m/z bin. Adjust the bin width to change the resolution.

To compare raw MS1 signals, set **Scan filters** to MS1 and **MS data selection** to **RAW**.
Choose an **m/z** range around a signal in your data. The example uses m/z 371.1004–371.1021
and a **Bin width** of 0.0001.

[![Scan histogram setup for four files, showing the MS1 filter, RAW data, m/z range, and bin width](scan-histogram-setup.png)](scan-histogram-setup.png)

To fit a peak in the distribution, expand **Gaussian fit**, enter the same m/z limits, select
**Gaussian fit**, and click **Update**. Use **Toggle legend** to show the fit summary.
The curve follows the signal distribution near m/z 371.101.

[![Scan histogram with a fitted Gaussian curve, dashed fit markers, legend, and the fit controls open](scan-histogram-plot.png)](scan-histogram-plot.png)

<https://youtu.be/31hwc74vUjA>

### **Parameters**

#### **Scan filters**

Select scans by MS level, polarity, retention time, and other
[scan selection filters](../../module_docs/scan_selection/scan_selection.md).

#### **MS data selection**

Use mass lists from mass detection or select raw data for centroided scans.

#### **m/z**

Limit the range of the histogram (can improve performance).

#### **Signal intensity range**

_Optional parameter_

Allows to limit signal intensities (can improve performance).

#### **Mass defect**

_Optional parameter_

Filters for mass defects in the signals.

#### **Type**

Type of the histogram to be created. Available options:

- m/z,
- Intensity,
- Intensity (noise recalibrated),
- Mass defect.

#### **Bin width**

The binning width to count m/z value occurence in scans.

#### **Use mobility scans**

If the input data has ion mobility dimension, this data can be used instead of the data from the summed frames.

## **Scan inject time analysis**

[//]: # (TODO)

## **MS(n) spectra tree**

[//]: # (TODO)

[//]: # (TODO Describe MS plot window)

[//]: # (TODO Decribe chromatogram window)

[//]: # (TODO 2D plot//)

{{ git_page_authors }}
