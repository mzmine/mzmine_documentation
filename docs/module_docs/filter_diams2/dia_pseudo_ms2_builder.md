# DIA Pseudo MS2 Builder (experimental)

## Description

:material-menu-open: **Feature list methods → Feature list filtering → DIA pseudo MS2 builder**

In data-independent acquisition (DIA), all precursor ions within a broad (or cycling) isolation
window are co-fragmented simultaneously. There are no direct precursor–fragment pairs as in DDA.
This module reconstructs a **pseudo MS2 spectrum** for each MS1 feature by identifying MS2
fragment signals that co-elute with the feature across the retention time dimension, optionally
verified by Pearson correlation of their ion chromatograms.

!!! warning

    This module must be run **before alignment**, because it operates on single-file feature
    lists only. Running it on an aligned (multi-file) feature list will produce an error.

## Parameters

#### Feature lists

The feature list (s) to process. Must contain features from a single raw data file each.

#### MS2 scan selection

Selects which scans in the raw data file are treated as MS2 scans. The default selects all
scans at MS level 2. All permissible MS2 scans must have been processed
by [mass detection](../featdet_mass_detection/mass-detection.md).

See [Scan selection filters](../scan_selection/scan_selection.md) for all available criteria and
combination rules.

#### Algorithm

Selects how pseudo MS2 spectra are paired to features. Four options are available: [RT
correlation](#rt-correlation-_default_)
(default), [No correlation](#no-correlation), [Sliding m/z window](#sliding-mz-window) (sliding
quadrupole DIA only), and **Auto**, which selects one of these per file.

---

### RT correlation _(default)_

Correlates the chromatographic shape (EIC) of each fragment ion with the MS1 feature shape over
the feature's retention time range. Only fragments with sufficient correlation are retained in the
pseudo spectrum. Both the MS2 scan selection and the quadrupole isolation window are taken into
account (quadrupole-aware).

#### RT correlation parameters

##### Minimum feature intensity

Only MS1 features with a height above this threshold are processed. Weaker features are skipped.
Default: 5 000.

##### Minimum fragment intensity

Only MS2 fragment ion traces with a maximum intensity above this threshold are considered as
candidates. Default: 1 000.

##### Number of correlated points

Minimum number of data points used for the Pearson correlation between the MS1 and MS2 EICs.
Should reflect the expected number of MS2 scans acquired across a chromatographic peak. Depends
on the DIA cycle time and chromatographic peak width. Default: 5.

!!! Note:

    If you want to process data with less than 5 points on a peak, you need to enable the advanced 
    parameters and set the **Minimum correlated points per edge** to a lower value. The default 
    value enforces at least 2 points per edge. (Which means 2 per side plus the apex = 5)

##### Minimum Pearson correlation

Minimum Pearson correlation coefficient (R) between the MS1 feature shape and a fragment ion
EIC. Fragment ions below this threshold are excluded from the pseudo spectrum. Default: 0.80.

##### MS2 scan-to-scan m/z tolerance

m/z tolerance used for matching fragment ion signals across consecutive MS2 scans when building
fragment EICs. Default: ±0.005 Da or ±15 ppm.

##### Advanced parameters _(Optional)_

###### Relative intensity threshold _(Optional)_

Scans below this fraction of the chromatogram maximum are excluded from the correlation
calculation. This avoids correlating noise at the chromatographic baseline. Default: 0.1 % (mzmine ≥
4.8) / 10 % (mzmine < 4.8).

###### Minimum correlated points per edge

Minimum number of correlated data points required on **each** side of the chromatographic apex for a
fragment to be correlated with the feature. Fragments
whose traces do not reach this number on both edges are not correlated and therefore excluded.
Options:

- **Default** — 2 points per edge.
- **Custom** — set your own value. Higher values require more of the peak shape to match, which
  can remove fragments of narrow peaks; lower values accept fragments with fewer points.

When the advanced parameters are disabled, 2 points per edge are used, the same value as before
this parameter was added.

#### RT correlation algorithm

1. **Isolation window extraction** — DIA MS2 scans are grouped by their quadrupole isolation
   window (m/z range). Each unique isolation window is treated separately.

2. **Fragment EIC building** — Within each isolation window, the ADAP chromatogram builder is
   run on the MS2 scans to extract fragment ion chromatograms (EICs). The scan-to-scan m/z
   tolerance controls how signals are traced across scans.

3. **Feature–fragment correlation** — For each MS1 feature above the minimum intensity
   threshold, the isolation windows whose m/z range covers the precursor m/z are identified.
   For each candidate fragment EIC in those windows, the Pearson correlation with the MS1 feature
   shape is computed over the feature's RT range using at least **Number of correlated points**
   data points. Only fragments meeting the **Minimum Pearson correlation** threshold are kept.

4. **Pseudo spectrum assembly** — Retained fragments are assembled into a pseudo spectrum
   (`DIA_PSEUDO_MS2`). When multiple pseudo spectra are produced (e.g. from multiple isolation
   windows with the same collision energy), a consensus is computed retaining only fragment ions
   that appear in all individual spectra.

5. **Assignment** — The pseudo spectrum is assigned to the feature as its MS2.

---

### No correlation

Assigns the closest MS2 scan (s) to each feature by retention time without any shape correlation
filter. The isolation window is still checked (quadrupole-aware), so only scans whose isolation
window covers the feature's precursor m/z are considered. For IMS data, the mobility range is
also checked.

This option is faster but yields pseudo spectra (`UNCORRELATED`) that may contain fragment ions
from co-eluting precursors isolated in the same window. This requires extra care with interpreting
the MS2 spectra, as no cleanup is done.

!!! tip

    Run **RT correlation** first to assign high-confidence pseudo MS2s, then run **No
    correlation** (with **Replace existing MS2 spectra** disabled) to add MS2s to features
    that did not receive one from the correlation step.

#### No correlation parameters

##### Replace existing MS2 spectra

If enabled, any MS2 scans already assigned to a feature are replaced by the ones found by this
module. If disabled, features that already have MS2 scans are skipped. Default: disabled.

#### No correlation algorithm

1. For each feature, a search finds the MS2 scan closest to the feature's apex RT.
2. Scans are expanded outward from the apex until no scan falls within the feature's RT range.
3. Only one scan per collision energy is retained (the first matching one encountered).
4. For IMS data (diaPASEF), mobility scans within the feature's mobility FWHM are merged into
   a single pseudo spectrum; the isolation window and mobility range are both checked for a match.
5. The resulting pseudo spectra are assigned to the feature.

---

### Sliding m/z window

For DIA methods with a **sliding quadrupole** (SCIEX ZT Scan DIA), where the isolation
window moves continuously across the m/z range within each cycle. In addition to the retention
time dimension, this option checks the intensity correlation of fragment and precursor ions along
the quadrupole (Q1) m/z dimension.

!!! warning

    Only use this option for ZT Scan DIA data. It does not work with regular **narrow window DIA**.

#### Sliding m/z window parameters

##### Minimum fragment intensity

Only fragment ions above this intensity are considered. The value also applies to the selected
pre-grouping, so the RT correlation pre-grouping has no separate fragment intensity parameter.
Default: 1 000.

##### Pre-grouping

Selects how candidate fragments are pre-grouped in the retention time dimension before the m/z
correlation. Default: **RT correlation**.

- **RT correlation** — uses the same parameters as the
  [RT correlation](#rt-correlation-parameters) option above, except **Minimum fragment
  intensity** (see above), plus **Fragment rescue**.
- **No correlation** — uses the same parameters as the
  [No correlation](#no-correlation-parameters) option above.

##### Fragment rescue

Only available with the **RT correlation** pre-grouping. Rescues fragments that fail the **Minimum
Pearson correlation** in the RT dimension if their Q1 profile (the intensity of the
fragment across the sliding isolation windows) has a clear peak shape. Default: **Off**.

- **Off** — no rescue, only fragments passing the RT correlation are kept.
- **Lipidomics** — Q1 shape 4/2, minimum RT Pearson r ≥ −0.4.
- **Metabolomics** — Q1 shape 4/2, minimum RT Pearson r ≥ 0.
- **Custom** — set the Q1 shape and RT floor independently:
    - **Q1 – Strict (4/4)** or **Q1 – Mild (4/2)**: minimum number of non-increasing steps on
      the two flanks of the Q1 profile. The second number is the minimum for the shorter flank.
    - **RT – Strict (r ≥ 0)** or **RT – Mild (r ≥ −0.2)**: minimum RT Pearson correlation of a
      rescue candidate.

Batches saved before fragment rescue existed load with rescue set to **Off**, so they produce the
same result as before.

---

### Auto (recommended)

Selects the algorithm for each file from its MS2 isolation windows. Use it for batches that mix
DIA methods or when you don't want to tune the correlation parameters yourself.

1. **Acquisition mode** — mzmine classifies the acquisition mode when the data is imported. When you
   run multiple acquisition modes within a single file (e.g. diaPASEF and PASEF), narrow the **MS2
   scan selection** to the diaPASEF range.
2. **File without DIA data** — if less than half of all MS2 acquisitions belong to such repeating
   windows (e.g. DDA data), the file is skipped and keeps its MS2 spectra.
3. **SCIEX ZT Scan DIA data** — at least 30 repeating m/z windows that
   tile the m/z range in near-linear steps (median gap between windows ≤ 0.5 m/z, step ≤ 15 m/z).
   **Sliding m/z window** is used with RT correlation pre-grouping and fixed settings:
   3 correlated points, minimum Pearson correlation 0.6, relative intensity threshold 0.01 %,
   1 correlated point per edge, fragment rescue off.
4. **All other DIA data** (including sliding windows of other vendors) — **RT correlation** with
   its default correlation settings (5 correlated points, minimum Pearson correlation 0.80,
   advanced parameters disabled).

#### Auto parameters

##### Minimum feature intensity

Only MS1 features with a height above this threshold are processed. Default: 5 000.

##### Minimum fragment intensity

Only fragment ions above this intensity are considered. Default: 1 000.

##### MS2 scan-to-scan m/z tolerance

m/z tolerance used to trace fragment ions across MS2 scans. Default: ±0.005 Da or ±15 ppm.

---

## Visualization

The results of DIA pseudo MS2 building can be inspected directly from the feature table. Right-click
any feature row and use the **Show** submenu.

### Pseudo spectrum

:material-menu-open: **Feature table → right-click → Show → Pseudo spectrum**

![Pseudo spectrum view](pseudo_spectrum_view.png)

Opens a two-panel view for the selected feature:

- **Top panel (mass spectrum):** Displays the pseudo MS2 spectrum — each bar represents one
  fragment ion that was retained after correlation filtering. The x-axis is m/z and the y-axis
  is intensity.

- **Bottom panel (chromatograms):** Shows the extracted ion chromatograms (EICs) for the feature
  and all its pseudo MS2 fragment ions across the retention time range. The selected feature's
  own EIC is shown as a filled area; each fragment ion's EIC is overlaid as a line. Co-eluting
  fragments with high Pearson correlation will visually track the shape of the precursor EIC.

This view is the primary way to assess whether the correlation-based pairing has produced a
chemically sensible pseudo spectrum.

#### Sliding quadrupole data

[![Pseudo spectrum view of a SCIEX ZT Scan DIA feature: (a) deconvoluted MS2 spectrum, (b) RT correlation of the MS1 feature and its fragment ions, (c) Q1 correlation of the fragment ions with the precursor m/z](pseudo_spectrum_view_sliding_mz.png)](pseudo_spectrum_view_sliding_mz.png)

For files acquired with a sliding quadrupole (e.g. SCIEX ZT Scan DIA), the view adds a third
panel:

- **(a) Deconvoluted MS2 spectrum** and **(b) RT correlation** — the two panels described
  above.
- **(c) Q1 correlation:** Shows the intensity of each pseudo MS2 fragment ion across the
  quadrupole isolation windows (x-axis: center m/z of the window), merged over the MS2 cycles
  around the feature's retention time. Fragments of the selected precursor peak at the precursor
  m/z (dashed line). A fragment that peaks at a different quadrupole m/z most likely belongs to
  another co-eluting precursor.

The Q1 panel is shown for pseudo spectra built with the **Sliding m/z window** option, and also
for **RT correlation** or **No correlation** pseudo spectra of sliding quadrupole files.

### DIA spectral mirror: correlated to all signals

:material-menu-open: **Feature table → right-click → Show → Dia spectral mirror: correlated to all
signals**

!!! note

    This option is only available for **ion mobility (IMS)** data.

![DIA spectral mirror](dia_spectral_mirror.png)

Opens a mirror spectrum plot comparing two versions of the pseudo MS2:

- **Top spectrum (pointing up) — "Correlated":** The pseudo MS2 spectrum assigned to the
  feature after RT correlation filtering. Contains only fragment ions whose EIC shape matched
  the precursor feature above the **Minimum Pearson correlation** threshold.

- **Bottom spectrum (pointing down) — "All signals":** A merged reference spectrum built from
  all mobility scans within the feature's mobility FWHM that fall inside the feature's RT range.
  This represents every signal detected in the isolation window at this retention time and
  mobility, without any retention time correlation filter applied.

The cosine similarity score between the two spectra, the number of matched signals, and the
explained intensity are displayed alongside the plot. Matched fragment ions are highlighted and
listed in an interactive table.

**How to interpret:** Signals present in the top spectrum but absent in the bottom are artefacts
and indicate a problem. Signals present in the bottom but absent in the top were rejected by the
correlation filter — inspect the EICs in the **Pseudo spectrum** view to judge whether the
rejection was correct. A high cosine score between the two indicates that the majority of signal
intensity in the isolation window is explained by the correlated pseudo MS2.

## Troubleshooting:

Q: I don't get a lot of MS2 scans for my DIA/MSe data.
A: Assignment of MS2 scans in DIA data relies on correlation of MS1 to MS2/MSe ion shapes. If your
peaks have less that 5 points, the default correlation settings will not have enough points for a
safe correlation. (see [Number of correlated points](#number-of-correlated-points))
If your data reproducibly has less than 5 points per feature, you can
use [RT correlation](#rt-correlation-_default_) and [No correlation](#no-correlation) and disable
the [Replace existing MS2 spectra](#replace-existing-ms2-spectra). That way you get correlated MS2s
where possible and uncorrelated MS2s for everything else. This requires extra care with interpreting
the MS2 spectra, as no cleanup is done.

Q: I don't have the [Auto](#auto-recommended) or [Sliding m/z window](#sliding-mz-window) option or
mzmine stops processing when I select the sliding option.
A: This functionality was introduced in mzmine 4.12 and is only available in official mzmine builds,
as the algorithm is not available in mzmine community. Usage of
the [Sliding m/z window](#sliding-mz-window) is available to **ALL** mzmine users, academic or
commercial.

---

{{ git_page_authors }}
