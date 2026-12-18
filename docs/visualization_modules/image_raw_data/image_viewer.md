# Imaging data viewer

Double-click an imaging file in **MS data files** to open it in the 2D visualizer. The image
appears above the spectrum. In the **Overlays** panel on the right, enter an m/z value or range
and select the **+** beside the field to add an ion image. Click a pixel to inspect its spectrum.
Click a signal in the spectrum to show its ion image. **Ctrl-click** (**⌘-click** on macOS)
toggles that m/z window while keeping the other overlays visible.

[![2D imaging visualizer with a scale bar, the selected pixel spectrum, and overlay settings](../intensity_map/img/image_2d.png)](../intensity_map/img/image_2d.png)

## Set an ion window when opening a file

Select the file, then choose **Visualization → Raw data → 2D visualizer** to specify scan filters
and the m/z window before opening the image. Select **Imaging (x, y)** in **Data dimensions**.
This setup selects raw MS1 data from m/z 281.2450 to 281.2520.

[![Imaging setup with an imzML file, MS1 scan filter, raw data source, and m/z extraction bounds](imaging-ion-window-setup.png)](imaging-ion-window-setup.png)

In the viewer, open **Display** to adjust the intensity colors and image normalization.
See [Imaging data in the 2D and 3D visualizer](../intensity_map/intensity_map_visualizer.md#imaging-data)
for mobility ranges, feature images, and side-by-side ion images.

{{ git_page_authors }}
