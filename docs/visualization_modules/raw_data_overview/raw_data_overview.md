# Raw data overview (LC-MS)

## Description

Double-click an LC-MS file in **MS data files** to open its raw data overview. To overlay several
files, select them and choose **Visualization → Raw data → Raw data overview**. Enable the
checkbox on the overview tab if you want it to follow changes to the file selection.

The chromatogram is on the left and the mass spectrum of the selected scan is on the right.
Click a scan in the table below the plots to inspect its spectrum. This example shows an MS1
scan at 4.07 min from the [public workshop dataset](../../pro/mzassist-first-analysis.md).

[![Chromatogram, spectrum of scan 2185, and scan table for the M1 workshop sample](raw-data-visualizer.PNG)](raw-data-visualizer.PNG)

## Chromatogram parameters

Expand **Chromatogram parameters** and select **Show XIC** to extract a chromatogram for a
specific m/z range. Enter the lower and upper bounds, then click **Update chromatogram(s)**.
The example uses m/z 300.1944–300.1974.

![Show XIC enabled with both m/z bounds entered and the Update chromatogram(s) button visible](raw-data-chromatogram.PNG)

Click **Setup** to choose a plot type. **Base peak intensity** shows the strongest signal in
each scan. **Total ion current** sums the signals. Use **Chromatogram scan selection** to
[filter the scans](../../module_docs/scan_selection/scan_selection.md).

![Chromatogram setup with the scan selection and plot type controls](raw-data-chromatogram-setup.PNG)

## Spectrum parameters

Expand **Spectrum parameters** and select **Show mass list** to overlay detected masses when
a mass list is available for the selected scan.

## Page Contributors

{{ git_page_authors }}
