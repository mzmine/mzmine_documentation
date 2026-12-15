# **Smoothing**

## **Description**

:warning: This module should be used after feature detection step is performed.

:material-menu-open: **Feature detection → Smoothing**

Smoothing is an optional feature that is used depending on the noisiness of the data. Smoothing allows to approximate a peak shape to the "ideal" shape defined by the target function of the used algorithm.

The **Smoothing algorithm** menu offers **Savitzky Golay** and **Loess smoothing**.

### **Savitzky-Golay smoothing**

This smoothing method is also implemented in **Raw data methods → Raw data filtering → Scan by scan filtering**. Its brief description is available in that [section](../filter_raw_data/filter-scan-by-scan.md#savitzky-golay-filter). For more details see [[1](#references)].

:material-lightbulb: The benefit of Savitzky–Golay is its efficiency. Due to a fixed user-defined window size and equal spacing, the weights are also fixed. As a result, the local fit need be solved only once.

### **Loess smoothing**

**LOESS (locally weighted smoothing)** or **LOWESS (Locally Weighted Scatterplot Smoothing)** is a non-parametric method that relies only on a smoothing parameter value and the degree of polynomial without a predefined function. Each polynomial is fitted locally depending on the defined bandwidth. 

More details on LOESS smoothing can be found in [[2](#references)].

:material-lightbulb: Can be slightly slower than the Savitzky-Golay algorithm (due to the repeated local fitting) but also a bit more precise.

## References

!!! quote " "

    1. A. Savitzky and M. J. E. Golay, Anal. Chem., 36, 1627 (1964). DOI: 10.1021/ac60214a047

    2.  William S. Cleveland & Susan J. Devlin (1988) Locally Weighted Regression: An Approach to Regression Analysis by Local Fitting, Journal of the American Statistical Association, 83:403, 596-610, DOI: 10.1080/01621459.1988.10478639
## **Parameters**

#### **Feature lists**

Feature lists that the module will take as an input.

#### **Smoothing algorithm**

Choose if Savitzky-Golay or LOESS smoothing will be used.

##### **Savitzky-Golay additional parameters**

**Retention time width (scans)**

Number of data points in the retention time smoothing window. The width determines the filter
coefficients.

**Mobility width (scans)**

Number of data points in the mobility smoothing window.

##### **LOESS additional parameters**

**Retention time width (scans)**

Number of scans to smooth in retention time dimension. 
Used to calculate a fraction of source points, which is subsequently used to calculate LOESS "bandwidth". "Bandwidth or "smoothing parameter" determines how much of the data is used to fit each local polynomial.

:material-lightbulb: Higher values of smoothing parameter lead to the smoother output but simultaneously to a larger loss of information.

**Mobility width (scans)**

Number of data point to smooth in mobility dimension. The points about previous parameter apply here as well.

## **Optimizing smoothing parameters using the preview**

### **Retention time dimension**

Smoothing chromatograms is optional.
The necessity of smoothing in RT dimension is determined by the noisiness of chromatographic peaks. These can be influenced by the overall spray stability, instrument accumulation times, transfer efficiency and many more.

Enable **Retention time width (scans)** and set the window width [1]. Enable **Show preview**,
choose a **Feature list** and **Feature**, and set **Preview dimension** to **Retention time** [2].
Set **Original feature list** to **KEEP** during optimization. **REMOVE** saves memory in large
batches by discarding the input list after smoothing.

[![Smoothing settings and retention time preview showing the original trace and smoothed profile](smoothingdialog.png)](smoothingdialog.png)

*mzmine 4.11.15 preview of the workshop sample `171103_PMA_TK_QC_01.mzML`. For the feature
at m/z 571.3528 and 3.77 min, the magenta line shows the original trace and the blue fill shows the
profile after Savitzky–Golay smoothing with a five-scan retention time window.*

### Mobility dimension

After resolving a feature in RT dimension, the mobilograms will be recalculated from the raw data (the resolved ion mobility trace). Therefore, a smoothing step is necessary if the data requires it. The smoothing dialog is opened via **Feature detection → Smoothing**

Enable **Mobility width (scans)** and set **Preview dimension** to **Mobility**. The width
depends on the number of spectra acquired in the observed mobility range. A width between 5 and
15 scans can be a starting point.

[![Smoothing settings and mobility preview showing the original mobilogram and smoothed profile](mobilitysmoothing.png)](mobilitysmoothing.png)

*Earlier mobility example at m/z 272.1276. The callouts connect the 11-point window [1] with
the **Mobility** preview dimension [2]. The original mobilogram is black and the smoothed profile
is filled in blue.*

{{ git_page_authors }}
