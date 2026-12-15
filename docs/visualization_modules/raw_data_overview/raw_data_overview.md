# Raw data overview (LC-MS)

## Description

Double-click an LC-MS file in **MS data files** to open its raw data overview. To overlay several
files, select them and choose **Visualization → Raw data → Raw data overview**. Enable the
checkbox on the overview tab if you want it to follow changes to the file selection.

The example overlays two runs from the [public workshop dataset](../../pro/mzassist-first-analysis.md).
The M1 sample is blue and PA14 is orange. Select a row in the scan table to compare spectra at
that retention time. Here, scan 2185 in M1 is selected at 4.07 min. The plot on the right shows
its spectrum alongside scan 2195 from PA14.

[![Two selected LC-MS files, overlaid base peak chromatograms and spectra, and the M1 scan table with scan 2185 selected](raw-data-visualizer.PNG)](raw-data-visualizer.PNG)

## Chromatogram parameters

Expand **Chromatogram parameters** and select **Show XIC** to extract a chromatogram for a
specific m/z range. Enter the lower and upper bounds, then click **Update chromatogram(s)**.
The example uses m/z 288.1929–288.1987. Zoom in around 4 min to compare the two peaks.

[![Extracted ion chromatograms for M1 and PA14 above the enabled Show XIC option, m/z bounds, and Update chromatogram(s) button](raw-data-chromatogram.PNG)](raw-data-chromatogram.PNG)

Click **Setup** to choose a plot type. **Base peak intensity** shows the strongest signal in
each scan. **Total ion current** sums the signals. Use **Chromatogram scan selection** to
[filter the scans](../../module_docs/scan_selection/scan_selection.md).

![Chromatogram setup with the Plot type menu open, showing Base peak intensity and Total ion current (TIC/XIC)](raw-data-chromatogram-setup.PNG)

## Spectrum parameters

Expand **Spectrum parameters** and select **Show mass list** to overlay detected masses when
a mass list is available for the selected scan.

## Page Contributors

{{ git_page_authors }}
