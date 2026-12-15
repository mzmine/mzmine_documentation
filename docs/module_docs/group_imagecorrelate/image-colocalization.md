# Image co-localization

## Description

:material-menu-open: Feature list methods → Feature grouping → Image co-localization.

This module systematically identifies and groups images sharing similar spatial ion distributions. The user can choose between various similarity measure (e.g. pearson correlation) and can apply different filtering options before image comparison.
After running the module, right-click a feature row and choose **Show → Co-located images**.
The [2D visualizer](../../visualization_modules/intensity_map/intensity_map_visualizer.md#opening-the-visualizers)
opens the selected ion image and its co-located images from the same raw data file, ordered by
similarity to the selected feature.

![Four ion images illustrating the 2D visualizer's side-by-side layout](../../visualization_modules/intensity_map/img/images_side_by_side.png)

*Example of the side-by-side layout in the 2D visualizer.*

[![Earlier co-localization result showing the reference ion image, a spectrum, and ranked matches](colocated_images.png)](colocated_images.png)

*Earlier result for the reference image at m/z 265.9614 (similarity 1.000). The smaller panels
show candidate m/z values and their scores relative to the reference. The adjacent spectrum
labels the m/z values of correlated features.*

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