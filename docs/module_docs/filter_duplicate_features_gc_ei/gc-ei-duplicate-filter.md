# GC-EI duplicate row filter

:material-menu-open: **Feature processing → Feature list filtering → GC-EI duplicate row filter**

Removes duplicate rows of the same compound from GC-EI feature lists. In GC-EI workflows, one
compound can end up in several rows, for example when the deconvolution picked different quantifier
ions in different samples and the alignment kept them apart. After gap filling, such rows have
almost the same retention time and similar pseudo spectra.

The filter compares rows by retention time, quantifier m/z, and the spectral similarity of their
merged pseudo spectra. Of each group of duplicates, the best row is kept: the row with the most
detected features. Depending on [Duplicate handling](#duplicate-handling), the features of the
duplicates are merged into the best row or simply removed.

Unlike the general [Duplicate feature filter](../filter_duplicate_features/duplicate_feature_filter.md),
this module uses the EI pseudo spectra, so co-eluting rows with different spectra (different
compounds) are kept.

!!! warning

    The module needs the pseudo spectra of the
    [GC-EI spectral deconvolution](../featdet_spectraldeconvolutiongc/spectraldeconvolutiongc.md).
    Rows without pseudo spectra are not checked and a warning is logged. Run it after gap filling,
    e.g., [GC-EI gap filling](../gapfill_gc_ei/gc-ei-gap-filling.md), as gap-filled rows of the same
    compound are easier to recognize.

The processing wizard adds this step to GC-EI workflows with the default settings below and the
tolerances from the wizard's chromatography and mass spectrometry settings.

---

## Parameters

[![GC-EI duplicate row filter parameter dialog with the default weighted cosine similarity settings](parameters.png)](parameters.png)

#### Feature lists

The GC-EI feature lists to filter.

#### Retention time tolerance

Maximum retention time difference between duplicate rows. After gap filling, duplicates of the same
compound have almost the same retention time, so this is usually the same tolerance as used for the
GC-EI spectral deconvolution. Default: 0.04 min.

#### m/z tolerance (scan-to-scan)

Used to merge and compare the pseudo spectra, to check the quantifier m/z values, and to re-extract
merged features. Default: 0.002 m/z or 10 ppm.

#### Quantifier m/z check

Defines how the quantifier m/z values (the m/z of the rows) are compared:

- **Quantifier in both spectra** _(default)_: the quantifier m/z of each row is part of the pseudo
  spectrum of the other row. This finds duplicates that use different quantifier ions of the same
  compound.
- **Same quantifier m/z**: both rows have the same quantifier m/z.
- **No m/z check**: only retention time and spectral similarity are compared.

#### Spectral similarity

Algorithm and minimum score to compare the merged pseudo spectra of two rows. See
[Spectral similarity measures](../id_spectral_library_search/spectral-similarity-measures.md) for the
available algorithms.

The default is the weighted cosine similarity with NIST (GC) weights, a minimum cosine similarity of
0.9, and **Handle unmatched signals** set to remove all unmatched signals. Unmatched signals are
removed because the pseudo spectrum of a gap-filled row or a low-intensity compound often lacks
weaker fragments. [Minimum matched signals](#minimum-matched-signals) guards against isomers
instead.

#### Minimum matched signals

Minimum share of the signals of the smaller pseudo spectrum that must be matched in the other pseudo
spectrum. Default: 50 %.

!!! tip

    Increase this value if isomers with similar spectra are merged. Decrease it if duplicates of
    low-intensity compounds are missed.

#### Duplicate handling

The best row of a group of duplicates is kept and its duplicates are removed.

- **Merge into best row** _(default)_: features of the duplicates replace missing or estimated
  (gap-filled) features of the best row. Features at a different m/z are re-extracted at the
  quantifier m/z of the best row and smoothed like the other features, so all features of a row are
  quantified on the same ion.
- **Remove duplicates**: no features are transferred.

#### Name suffix

Suffix added to the name of the new feature list. Default: `dup`.

#### Original feature list

Defines what happens to the original feature list: keep it, remove it, or process it in place.

---

## Algorithm {#algorithm}

1. **Merged spectra.** The pseudo spectra of all features of each row are merged (intensities summed
   within the m/z tolerance).
2. **Ranking.** Rows are ranked from best to worst: most detected (or manually integrated) features,
   then most features in total, then the highest feature, then the lowest row ID.
3. **Grouping.** Starting with the best row, every lower-ranked row within the retention time
   tolerance is a duplicate if it passes the quantifier m/z check, reaches the minimum spectral
   similarity, and shares the minimum fraction of matched signals. Duplicates are not compared
   further, so a group is always formed around its best row and never chained over several rows.
4. **Merging.** With _Merge into best row_, a feature of a duplicate is transferred to a sample only
   if it is more reliable than the best row's feature there: detected or manual beats estimated
   (gap-filled), estimated beats missing. If the re-extraction at the best row's m/z finds no signal,
   the feature is not transferred.

If features were merged, a row-dependent [intensity normalization](../norm_intensity/norm_intensity.md)
of the feature list, if present, is applied to them and the row values are updated.

---

{{ git_page_authors }}
