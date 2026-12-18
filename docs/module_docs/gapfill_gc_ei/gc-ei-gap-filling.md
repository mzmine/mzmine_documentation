# GC-EI gap filling

:material-menu-open: **Feature detection → Gap filling → GC-EI gap filling**

Fills missing features (gaps) in aligned GC-EI feature lists. A compound that was not detected in a
sample is only filled if its characteristic EI fragment ions are found there as co-eluting peaks.
This prevents filling a gap with background or with a neighbouring compound that happens to share
the quantifier m/z.

For each row, the module merges the pseudo spectra of all samples and takes the most intense
signals (the _top signals_). In every sample without a feature, it extracts the chromatograms of the
quantifier m/z and of the top signals around the row's retention time. If all of them have a peak
apex at the same retention time, the quantifier peak is added to the row as a gap-filled feature.

The chromatograms are smoothed with the same settings as the
[Smoothing](../featdet_smoothing/smoothing.md) step in the feature list's processing history, so
gap-filled features are comparable to detected features.

!!! warning

    The module needs the pseudo spectra of the
    [GC-EI spectral deconvolution](../featdet_spectraldeconvolutiongc/spectraldeconvolutiongc.md)
    and must run after alignment, e.g., with the [GC-EI aligner](../align_gcei/align_gc_ei.md).
    Rows without pseudo spectra are skipped and a warning is logged.

The processing wizard adds this step to GC-EI workflows and sets the tolerances from the wizard's
chromatography and mass spectrometry settings.

---

## Parameters

[![GC-EI gap filling parameter dialog with the default settings](parameters.png)](parameters.png)

#### Feature lists

The aligned GC-EI feature lists to gap-fill.

#### m/z tolerance (scan-to-scan)

Used to merge the pseudo spectra of a row and to extract the chromatograms of its signals in samples
with a gap. Usually the same tolerance as used for chromatogram building.
Default: 0.002 m/z or 10 ppm.

#### Number of top signals

Number of the most intense signals of the merged pseudo spectrum that must be found as co-eluting
peaks before a gap is filled. The quantifier m/z of the row always has to be found as well; a top
signal at the quantifier m/z counts as the quantifier. If a row has fewer signals, all of them are
used. Default: 3.

!!! tip

    More top signals make gap filling stricter. Fewer top signals fill more gaps of low-abundance
    compounds, whose spectra may lack weaker fragments.

#### Minimum detections per signal

A signal only counts as a top signal if it occurs in the pseudo spectra of at least this many
samples. This removes noise signals that appear in a single pseudo spectrum. Rows detected in fewer
samples use all of their pseudo spectra. Default: 2.

#### Retention time tolerance (sample-to-sample)

Maximum difference between the row retention time and the apex of the quantifier peak in a sample
with a gap. Usually the same tolerance as used for alignment. Default: 0.1 min.

#### Co-elution tolerance (intra-sample)

Maximum difference between the apex of the quantifier peak and the apices of the other top signals
in the same sample. Usually the same tolerance as used for the GC-EI spectral deconvolution.
Default: 0.04 min.

#### Minimum consecutive scans

A peak apex needs at least this many consecutive scans with signal around it. Usually the same value
as used for chromatogram building. Default: 4.

#### Name suffix

Suffix added to the name of the new feature list. Default: `gaps`.

#### Original feature list

Defines what happens to the original feature list: keep it, remove it, or process it in place.

---

## Algorithm {#algorithm}

For each row to fill:

1. **Top signals.** The pseudo spectra of all features of the row are merged (intensities summed
   within the m/z tolerance). Signals present in fewer than _Minimum detections per signal_ pseudo
   spectra are dropped, and the _Number of top signals_ most intense remaining signals are selected.
2. **Search window.** For each sample without a feature, chromatograms of the quantifier m/z and of
   the top signals are extracted from the mass lists of the scans used to build the original
   chromatograms. The window spans the row retention time ± the sample-to-sample tolerance (widened
   by the co-elution tolerance) and the retention time range of the detected features, plus 10 scans
   on each side for smoothing.
3. **Peak apices.** An apex is a local maximum that is higher than the two data points on each side
   and lies within at least _Minimum consecutive scans_ scans with signal. Single noise spikes on a
   rising baseline therefore do not count.
4. **Confirmation.** The quantifier apices within the sample-to-sample tolerance are checked from
   the one closest to the row retention time outwards. The first apex where every top signal has an
   apex within the co-elution tolerance is used. The closest apex is preferred over the highest so
   that a more intense neighbouring isomer is not filled into the row.
5. **Integration.** The feature spans the median peak width of the row's detected features
   (left and right of the apex separately), but stops at the valley to a neighbouring peak of the
   quantifier chromatogram. The feature is added with the status _Estimated_.

After all samples are processed, a row-dependent [intensity normalization](../norm_intensity/norm_intensity.md)
of the feature list, if present, is applied to the new features and the row values are updated.

---

{{ git_page_authors }}
