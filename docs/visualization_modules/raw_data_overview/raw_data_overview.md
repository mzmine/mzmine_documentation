# Raw data overview (LC-MS)

## Description

Double-click an LC-MS file in **MS data files** to open its raw data overview. To overlay several
files, select them and choose **Visualization → Raw data → Raw data overview**. Enable the
checkbox on the overview tab if you want it to follow changes to the file selection.

Select a row in the scan table to compare spectra at that retention time. The example shows
two runs from the [public workshop dataset](../../pro/mzassist-first-analysis.md). The blue and
orange traces on the left show the base peak chromatograms. The plot on the right compares
the spectra at the selected retention time of 4.07 min.

[![Two selected LC-MS files, overlaid base peak chromatograms and spectra, and the selected scan in the table](raw-data-visualizer.PNG)](raw-data-visualizer.PNG)

## Chromatogram parameters

Expand **Chromatogram parameters** and select **Show XIC** to extract a chromatogram for a
specific m/z range. Enter the lower and upper bounds, then click **Update chromatogram(s)**.
Zoom in on a peak to compare the two traces. The example shows the region around 4 min
for m/z 288.1929–288.1987.

[![Two overlaid extracted ion chromatograms above the enabled Show XIC option, m/z bounds, and Update chromatogram(s) button](raw-data-chromatogram.PNG)](raw-data-chromatogram.PNG)

Click **Setup** to choose a plot type. **Base peak intensity** shows the strongest signal in
each scan. **Total ion current** sums the signals. Use **Chromatogram scan selection** to
[filter the scans](../../module_docs/scan_selection/scan_selection.md).

![Chromatogram setup with the Plot type menu open, showing Base peak intensity and Total ion current (TIC/XIC)](raw-data-chromatogram-setup.PNG)

## Spectrum parameters

Expand **Spectrum parameters** and select **Show mass list** to overlay detected masses when
a mass list is available for the selected scan.

## Page Contributors

{{ git_page_authors }}
