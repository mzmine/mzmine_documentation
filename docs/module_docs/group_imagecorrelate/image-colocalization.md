# Image co-localization

## Description

:material-menu-open: Feature list methods → Feature grouping → Image co-localization.

This module systematically identifies and groups images sharing similar spatial ion distributions. The user can choose between various similarity measure (e.g. pearson correlation) and can apply different filtering options before image comparison.
After running the module, right-click a feature row and choose **Show → Co-located images**.
The [2D visualizer](../../visualization_modules/intensity_map/intensity_map_visualizer.md#opening-the-visualizers)
opens the selected ion image and its co-located images from the same raw data file, ordered by
similarity to the selected feature.

[![The 2D visualizer showing the reference ion and three co-located ion images in a grid, with their m/z windows marked in the pixel spectrum below.](colocated_images.png)](colocated_images.png)

*The reference image at m/z 297.153 is at upper left. The matches appear in descending Pearson
similarity. In reading order they are m/z 339.200 (0.821), 325.184 (0.820), and 311.169
(0.796). Each image uses its own intensity scale. The spectrum from pixel (77, 7) marks the four m/z windows.*

## Parameters

![Image co-localization settings with percentile filters and Pearson similarity](dialog.png)

#### Feature Lists
Select feature list

#### Intensity threshold for co-localization
This intensity threshold is used to filter data points (pixel) before image co-localization.

#### Minimum number of co-located pixels
Minimum number of locations (pixels) that must be co-located.

#### Ignore intensities below percentile
Optional. Keep intensities above the selected percentile after excluding zero-intensity pixels.
For example, 0.5 keeps intensities above the median.

#### Ignore high intensity outliers
Optional. Keep intensities below the selected percentile after excluding zero-intensity pixels.
For example, 0.99 excludes intensities above the 99th percentile.

#### Similarity measure
Select similarity measure.

#### Minimum similarity
"Minimum percentage for image similarity to be considered co-located."


{{ git_page_authors }}