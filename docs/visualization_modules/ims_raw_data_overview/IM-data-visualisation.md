# Ion mobility raw data overview (LC-IMS-MS)

Select an ion mobility file under **MS data files**, then choose **Visualization → Raw data →
Ion mobility raw data overview**. You can also right-click the file and choose
**Show ion mobility raw data overview**.

The six plots share the selected frame, mobility scan, and m/z value. Click a signal in the
**Frame heatmap** [5] to see its mobility spectrum [3] and follow it over time in the
**Ion trace chart** [6]. The dashed lines mark the selection.

[![Six linked ion mobility plots with m/z 614.3509 selected, overlaid EICs and mobilograms, and numbered panels and display controls](im-data-overview.png)](im-data-overview.png)

The two m/z ranges in **EIC/Mobilogram ranges** [7] have similar retention times in the
chromatogram [2]. The mobilogram [4] separates them. The orange trace peaks near 1.18
and the blue trace near 1.27 V·s/cm².

*Data from [Pauline Hans’s mzML conversion](https://doi.org/10.5281/zenodo.22671213) of the
[AlphaTims example](https://doi.org/10.1016/j.mcpro.2021.100149) by Willems and colleagues.
For this view, we selected 13 MS1 frames and split the combined spectra into scans by their
recorded mobility values.*

## Missing summed frame spectra after mzML import

An IMS mzML file can contain individual mobility scans without summed frame spectra.
The mzmine 4.11 example below shows a populated **Mobility scan** after mass detection while
the **Summed frame spectrum** and **BPC** panels still lack signal. The status indicators above
the mobilogram show detected masses in the mobility scans and missing masses in the selected
frame. [Test dataset used in the example](https://raw.githubusercontent.com/mzmine/mzmine/852a7a570d5d39d30102322185b6fda1480d7f75/mzmine-community/src/test/resources/rawdatafiles/additional/lc-tims-ms-pasef-a_2frames.mzML)

[![Full IMS overview before scan merging, with status checks, a populated mobility spectrum and mobilogram, blank summed-frame plots, and display controls](im-data-before-scan-merging.png)](im-data-before-scan-merging.png)

Run [mass detection](../../module_docs/featdet_mass_detection/mass-detection.md) for all mobility
scans first, then run
[Mobility scan merging](../../module_docs/featdet_mobility_scan_merging/mobility-scan-merging.md)
to create the summed frame spectra. The mzwizard includes these steps when you build an IMS
workflow for input that requires frame merging.

## Summed frame spectrum panel [1]

The MS spectrum corresponding to
each [frame](../../terminology/ion-mobility-terminology.md#accumulations-mobility-scans-and-frames)
is shown in this panel. The displayed MS spectrum is the sum of all
the [mobility scans](../../terminology/ion-mobility-terminology.md#accumulations-mobility-scans-and-frames)
acquired over that frame (
see [Ion mobility spectrometry terminology](../../terminology/ion-mobility-terminology.md)).

## BPC panel [2]

In this panel,
the [base peak chromatogram](../../terminology/general-terminology.md#base-peak-chromatogram) is
displayed.
Each data point corresponds to an
individual [frame](../../terminology/ion-mobility-terminology.md#accumulations-mobility-scans-and-frames).
Click a point in the chromatogram to select another frame and update the summed frame spectrum,
frame heatmap, and mobilogram. The chart displays base peak intensity.

## Mobility scan [3]

Displays the scan at the current selected mobility value. A scan can be selected by clicking in the
mobilogram plot, the frame heatmap or the ion trace chart.

Clicking in the spectrum updates the selected m/z value.

## Mobilogram chart [4]

Displays the total ion mobilogram at the selected retention time/frame (see frame spectrum) in the
colour of the selected raw data file.
Additional ranges for mobilograms can be added using the displaying parameters.

Clicking in the mobilogram updates the selected mobility value.

## Frame heatmap [5]

Displays the selected frame as a 2D-heatmap. The signal intensity is displayed as a continuous
colour scale.

Clicking in the heatmap updates the selected mobility and m/z values.

## Ion trace chart [6]

Plots the intensity distribution of the selected m/z value along the retention time (domain) and
mobility (range) axes within the currently set **Retention time width** (
see [displaying parameters](#displaying-parameters-7))

## Displaying parameters [7]

Parameters to adjust the visualisation.

**Mobility scan noise level**: This parameter controls the signals shown in
the [Mobility scan panel (3)](#mobility-scan-3) and the [Frame heatmap (5)](#frame-heatmap-5). For
example, a noise level of 5.0E1 will remove signals below this intensity.

**Frame noise level**: This parameter sets a threshold for the signals shown in the [Summed frame
spectrum panel](#summed-frame-spectrum-panel-1).

**m/z tolerance**: A tolerance range for displaying chromatograms, mobilograms, and ion traces of
the selected m/z value.

**Scan selection**: Use this to switch between the selected scans, e.g., MS1 and MS2.
See [Scan selection filters](../../module_docs/scan_selection/scan_selection.md) for all available
criteria and combination rules.

**Retention time width**:
Boundary around the currently selected retention time to build ion traces for the selected m/z.

**Mobilogram bin width (abs)**:
Bins the given number of mobility scans together. Achieves a smoother visualisation.
May be used to manually investigate the effects of altering the bin width in
the 
[IMS expander](../../module_docs/lc-ims-ms_featdet/featdet_ims_expander/ims-expander.md#override-default-mobility-bin-width-scans)
to also achieve smoother mobilograms during feature detection.

**EIC/mobilogram ranges**:
Manually add m/z ranges that are visualised constantly. Either define a range, or just define the
center of the range and click add. In the latter case, the **m/z tolerance** is used around the
given
m/z.
