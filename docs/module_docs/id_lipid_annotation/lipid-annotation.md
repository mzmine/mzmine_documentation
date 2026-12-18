# Lipid Annotation

## Description

:material-menu-open: **Feature list methods → Annotation → Search spectra → Lipid Annotation**

Lipid Annotation starts from a processed feature list. It matches the precursor *m/z* and
polarity to candidate lipid ions, then searches the associated MS/MS spectra using fragmentation
rules specific to each lipid class and adduct. mzmine ranks the resulting annotations by
[overall quality score](#minimum-overall-quality-score).

For an end-to-end walkthrough from raw data to two reviewed annotations, follow the
[LC-MS/MS lipidomics workflow](../../workflows/lipidomics/lc-msms-lipidomics.md).

## Configure a search {#configure-a-search}

1. **Select a feature list.** For an MS/MS search, first detect masses in the fragment spectra
   and associate those spectra with the features. In LC-DDA data, [MS/MS scan pairing](../featdet_ms2_scan_pairing/ms2_scan_pairing.md)
   can run during peak resolving or as the **Group MS2 scans with features** module.
2. **Choose the analysis type and candidate space.** Match **Lipid analysis type** to your
   separation. Select chemically plausible **Lipid classes**, **Side chain parameters**, and
   **Advanced → Ions to ignore** for your sample, polarity and mobile-phase additives.
   Use **Show database** to inspect which candidates fall within your precursor mass window.
3. **Choose the fragment evidence to search.** Enable **Search for lipid class specific
   fragments in MS/MS spectra**. To inspect matches from individual DDA scans, choose
   **Merge & select fragment scans → Input scans** and **Select input scans → All scans**.
   Set the MS1 and MS2 tolerances from mass errors measured at each level. Leave
   **Keep unconfirmed annotations** off when you need MS/MS-backed results.
4. **Run the search and review the scores.** Use the [Lipid dashboard](../../visualization_modules/lipid_annotation_qc_dashboard/lipid_annotation_qc_dashboard.md)
   to check competing candidates, adducts and matched fragments before reporting a result.
   Use a fresh feature list when comparing search settings because a rerun can carry forward
   previous lipid matches.

## Inspect matched fragments

The feature table shows the highest-ranked lipid annotation for each row. In this plasma
example, the first row shows **TG 16:0_18:0_18:1** with an overall quality score of **0.684**.
The small spectrum at the right shows which MS/MS signals support the annotation.

[![Lipid annotations, quality scores, and matched MS/MS signals for a triglyceride and a phosphatidylcholine](featurelist-example.png)](featurelist-example.png)

Right-click the row and choose **Show → Matched lipid signals** to inspect the assignments.

[![Feature table with the triglyceride row selected and Matched lipid signals highlighted in the Show submenu](contextmenu-matched-signals.png)](contextmenu-matched-signals.png)

In the **Lipid matches** tab, the three blue peaks mark the matched signals. Their labels
show the assigned acyl chains, fragment formulas, m/z values, and mass errors. The **60.0**
in the header means that these signals explain **60.0% of the MS/MS intensity** after
excluding the precursor in this example. This percentage contributes to the overall quality
score in the feature table.

[![Matched spectrum for TG 16:0_18:0_18:1 with three labeled acyl chains and the lipid and scan details on the right](matched-lipid-signals.png)](matched-lipid-signals.png)

To compare this spectrum with the other evidence, select the same row in the
[Lipid annotation QC dashboard](../../visualization_modules/lipid_annotation_qc_dashboard/lipid_annotation_qc_dashboard.md#matched-lipid-signals).
The **Lipid annotation quality** panel shows the rounded overall score of **68%** alongside
**60%** for **MS2 diagnostics**. The bottom panels show where the feature falls in the
Kendrick mass plot, its retention time relative to other triglycerides, and its isotope pattern.

[![Lipid annotation QC dashboard with the same triglyceride selected in the feature table and all six linked panels](lipid-qc-dashboard.png)](lipid-qc-dashboard.png)

## Recommended citations

!!! info

    When using the Lipid annotation module, consider citing the original lipid annotation paper and
    the MZmine 3 paper. For custom lipid classes, cite the lipid A study by Rudt et al., which
    describes the custom class tool.

    1. Korf, A., Jeck, V., Schmid, R., Helmer, P. O., & Hayen, H. (2019). Lipid Species Annotation at Double Bond Position Level with Custom Databases by Extension of the MZmine Open-Source Software Package. Analytical chemistry, 91(8), 5098-5105. doi:10.1021/acs.analchem.8b05493
    2. Rudt, E., Froning, M., Heuckeroth, S., et al. (2025). [Rapid MALDI-MS/MS-Based Profiling of Lipid A Species from Gram-Negative Bacteria Utilizing Trapped Ion Mobility Spectrometry and mzmine](https://doi.org/10.1021/acs.analchem.4c05989). Analytical Chemistry, 97(14), 7781–7788.
    3. Schmid, R., Heuckeroth, S., Korf, A., et al. Integrative analysis of multimodal mass spectrometry data in MZmine 3, Nature Biotechnology (2023), doi:10.1038/s41587-023-01690-2.

## Parameters

![Lipid Annotation settings with reversed-phase LC–MS, lipid classes, and MS/MS fragment matching](lipid-annotation-parameters.png)

The screenshots show example selections. Choose tolerances and lipid classes for your acquisition.

#### Lipid analysis type

Select the analysis type used for the experiment. It determines how retention time contributes
to the annotation score.

- `LC-MS (reversed phase)` enables reversed-phase retention-time trend scoring.
- `LC-MS (HILIC)` enables HILIC class-window scoring.
- `Direct infusion` and `Imaging` disable retention-time-based scoring.

#### Lipid classes

Expand a category and main class to select individual backbones. Each selected class contributes
candidate ions and its own fragmentation rules. For example, include diacylglycerophosphocholines
when looking for diacyl PCs. Include alkylacyl PCs separately if they are plausible in the sample.

#### Side chain parameters
![side-chains](side-chain-parameters.png)

Set the allowed chain lengths (carbons) and double bond equivalents (DBE) **per chain**. Each
selected class defines how many chains contribute to the lipid. The supplied plasma batch uses
`12` to `26` carbons and `0` to `6` DBE per chain. Widen the range if expected chains fall
outside it.

!!! tip

    Enable `Only search for even chain length` to skip odd-chain candidates when they are unlikely in your samples.

#### m/z tolerance MS1 level

Set the tolerance for matching the feature's average MS1 *m/z* to the theoretical precursor
ion. At each mass, mzmine uses the larger of the absolute and ppm windows.

#### Minimum overall quality score [%]

Set the minimum score for retaining an annotation after mzmine scores the feature list. The
default is 60%. Use the score to prioritize candidates for review. The components include

- MS1 mass accuracy
- MS/MS explained intensity when fragment searching is enabled
- adduct agreement between the lipid annotation and the row ion identity
- isotope pattern similarity
- interference by competing annotations in the same row
- optional elution-order scoring for LC-based experiments

#### Override quality score weights

Optionally, override the default component weights of the overall quality score. This is useful if you want to emphasize or down-weight specific evidence types such as MS/MS, isotope pattern, adduct agreement, or elution order.

For `Direct infusion` and `Imaging`, retention-time-related weights are not used.

#### Search for lipid class-specific fragments in MS/MS spectra
![Fragment search parameters with Input scans and All scans selected](MSMS-Parameters.png)

Enable this option to compare the processed MS/MS peaks with the fragmentation rules for each
candidate class and ion. MS/MS mass detection and scan pairing must have run first.

- **Merge & select fragment scans** controls which associated spectra are searched. **Input
  scans → All scans** searches each associated input spectrum individually. Start there when
  you want to trace an annotation to a specific acquired scan. Use merge options when the associated
  spectra are comparable and you want a consensus. Check which files and collision energies
  contribute to the merged spectrum.
- **m/z tolerance MS2 level** controls matching of fragment ions or neutral losses. Set it
  for the fragment analyzer and acquisition, independently of the MS1 tolerance.
- **Keep unconfirmed annotations** allows exact-MS1 candidates to pass to scoring when the
  feature has no associated spectrum or the searched spectra lack sufficient diagnostic
  fragments. These candidates carry an unconfirmed status. With the option off, the MS/MS
  search requires evidence from the fragmentation rules. Turning the entire fragment search
  off runs a mass-only search, which yields unconfirmed candidates.

For fragment validation, mzmine checks for one rule-rated major fragment or two rule-rated
minor fragments. The molecular-species assignment also depends on whether the matching fragments
support a consistent chain composition. MS/MS explained intensity contributes to the overall
quality score.

#### Search for custom lipid class
![custom-lipid-class-parameter](custom-lipid-class-parameter.png)

If selected, user-defined custom lipid classes are added to the search scope. Click `Add...` or double-click an existing custom class to open the configuration dialog. Configured custom classes can be exported and re-imported for later analyses.

!!! tip

    If you want a lipid class to become part of the default presets, consider contributing it to the code base or contacting the developers.

![custom-lipid-class-dialog](custom-lipid-class-dialog.png)

#### Advanced

#### Ions to ignore

Selected ion notations can be excluded from annotation. This is especially important in negative mode when acetate or formate buffers are used as LC eluents. Many preset lipid classes contain fragmentation rules for both ion types, so excluding chemically implausible adducts can strongly reduce false positives.

Since mzmine does not know the exact LC setup, it is recommended to rule out ion types that are unlikely to form in the experiment.

The list only takes effect when **Advanced** is enabled. Every checked ion type is excluded, so check only the adducts you want to remove. A batch created by the processing wizard saves every ion type as checked with **Advanced** off. Clear the list before you enable **Advanced**, otherwise no lipid is annotated.

!!! danger

    The mass difference between formate and acetate is `CH2`, exactly the same difference as one lipid-chain carbon increment. Including both ions in negative-mode data can therefore create false positive annotations.

#### Show database
![lipid-database](lipid-database.png)

Click `Show database` at the bottom of the setup window to open a tab containing all lipids generated for the current class and chain settings.

The generated lipids are displayed in a table and in two Kendrick mass plots &#40;KMD CH2 on the left, KMD H on the right&#41;. Lipids interfering in the selected m/z window are shown in grey, isobaric lipids in red, and the remaining entries in green.

!!! tip

    A good starting point is to select one preset lipid class in the combo box at the bottom left corner and inspect the generated search space.

## Custom lipid classes and fragmentation rules

As described above, custom lipid classes can be defined, stored, exported, and reused.
For the lipid A example from Rudt et al., download the raw data, mzmine batch files and custom
lipid-class JSON files from [MassIVE MSV000096293](https://doi.org/10.25345/C5707X11F).

The following parameters need to be configured:

#### Lipid Category

Select the lipid category. The selected category influences the annotation algorithm because different rules are applied for species-level and molecular-species-level construction. For example, sphingolipid chain types and sphingolipid fragmentation rules should be used with the `Sphingolipids` category.

Currently available lipid categories:

- Fatty Acyls
- Glycerolipids
- Glycerophospholipids
- Sphingolipids
- Sterol Lipids

#### Lipid Main Class

Select a lipid main class. The selection is for reference only and has no impact on the annotation process.

#### Custom lipid class name

Define a name for your lipid class. The name is for reference only.

!!! warning

    Must be unique when using multiple custom lipid classes.

#### Custom lipid class abbreviation

Define an abbreviation of the lipid class. The abbreviation will be used for the shorthand annotation.

#### Lipid backbone molecular formula

Define the molecular formula of a lipid class without lipid chains. For example, for diacylglycerophosphocholines (`PC`) use the glycerol-choline backbone formula `C8H20O6PN`.

!!! warning

    Compared to other lipid categories, sphingolipids share atoms in the backbone chain and the polar headgroup. Therefore, the determination of the backbone formula is more complicated.

    For example, for sphingosine use `C3H9N` as the lipid backbone formula. Missing oxygens are added by the selected sphingolipid backbone chain.

#### Add lipid chains

Add lipid side chains by selecting `Add...`. The following chain types are currently supported:

- Acyl chain
- Acyl mono hydroxy chain
- Alkyl chain
- Amid chain
- Amid mono hydroxy chain
- Sphingolipid mono hydroxy backbone chain
- Sphingolipid di hydroxy backbone chain
- Sphingolipid tri hydroxy backbone chain

!!! warning

    When using sphingolipid backbone chains, make sure to use `Sphingolipids` as the lipid category.

### Add fragmentation rules
![fragmntation_rules_parameters](lipid_fragementation_rule_parameters.png)

#### Polarity

Select polarity (+ or -).

#### Ionization method

Select an ion notation from the combo box. The ion notation will also be considered when calculating the intact lipid ion.

#### Lipid fragmentation rule type

!!! tip

    Use the pseudo spectrum on the right, which contains in-silico fragments based on the defined rules, to validate custom fragmentation rules.

The following fragmentation rule groups are currently supported:

- Headgroup rules: `Headgroup fragment`, `Headgroup fragment nl`
- Acyl-chain rules: `Acylchain fragment`, `Acylchain fragment nl`, `Acylchain plus formula fragment`, `Acylchain plus formula fragment nl`, `Acylchain minus formula fragment`, `Acylchain minus formula fragment nl`, `Two acylchains plus formula fragment`
- Alkyl-chain rules: `Alkylchain fragment`, `Alkylchain fragment nl`, `Alkylchain plus formula fragment`, `Alkylchain plus formula fragment nl`, `Alkylchain minus formula fragment`, `Alkylchain minus formula fragment nl`

!!! warning

    Use sphingolipid-related rules only when `Sphingolipids` is selected as the lipid category.

- Sphingolipid backbone rules: mono-, di-, and tri-hydroxy backbone fragments; plus-formula fragments; plus-formula neutral losses; minus-formula fragments; and minus-formula neutral losses
- Amid-chain rules: `Amid chain fragment`, `Amid chain fragment nl`, `Amid chain plus formula fragment`, `Amid chain plus formula fragment nl`, `Amid chain minus formula fragment`, `Amid chain minus formula fragment nl`
- Oxidized amid-chain rules: `Amid mono hydroxy chain fragment`, `Amid mono hydroxy chain plus formula fragment`, `Amid mono hydroxy chain minus formula fragment`
- `Precursor`: special case for fatty acids that checks if only the precursor is present


## Results and downstream review

After annotation, matched lipids are stored directly on the feature list rows together with their annotation status and overall quality score.

If you expected more lipid annotations, [see how changing the minimum overall quality score
affects which candidates mzmine retains](../../workflows/lipidomics/lc-msms-lipidomics.md#few-lipid-annotations).

- Right-click the feature list and choose **Show lipid dashboard** to compare annotations
  across the list. Use the [dashboard views](../../visualization_modules/lipid_annotation_qc_dashboard/lipid_annotation_qc_dashboard.md)
  to check the quality score, retention time, isotope pattern and spectrum for any candidate
  you select.
- Right-click a feature row and choose **Show → Matched lipid signals** to
  [inspect the matched fragments](#inspect-matched-fragments) and their source scans.
  Check **Matched Scan number** under **Raw data information**.
- Use [Lipid annotation summary](../../visualization_modules/lipid_annotation_summary/lipid_annotation_summary.md) for a quick class-level overview of the annotated feature list.
- Use [ECN plots](../../visualization_modules/ecn_plots/ecn_plots.md) for retention-time trend inspection of annotated lipids.
- Use [Lipid annotation multi-row cleanup](#lipid-annotation-cleanup) to remove duplicate lipid annotations across rows. Cleanup can be applied globally or only within an RT tolerance window, and can prioritize preferred ionization types for selected lipid classes.
- Use [Set preferred lipid annotation level](#set-lipid-annotation-level) to switch the displayed annotation level between species and molecular species level.

## Lipid annotation multi-row cleanup {#lipid-annotation-cleanup}

:material-menu-open: **Feature list methods → Annotation → Lipid annotation multi-row cleanup**

The same lipid is frequently annotated on several feature list rows, because it was detected as
different ion species. If for example PC 36:2 is annotated as `[M+H]+` on one row and as `[M+Na]+`
on another, both rows report the same lipid. This module keeps the best row per lipid annotation and
removes the annotation from all other rows.

Winner selection works as follows:

- If an ionization preference rule matches the lipid class of the annotation, the row with the
  preferred ionization wins.
- If no rule matches - which is the default for all classes - the row with the higher overall
  quality score wins.

After the cleanup, the overall quality scores of the feature list are recalculated.

!!! warning

    Removing an annotation is permanent for that feature list. Run the cleanup on a copy, or keep
    the original feature list, if you want to compare before and after.

### Parameters

#### Feature lists

The feature lists to clean up.

#### Ion preferences

A list of rules that define the preferred ionization per lipid class. Each rule is scoped by the
lipid hierarchy - lipid category, main class, or individual lipid class - and names the ionization
that should win for that scope. The list is empty by default, which means every class falls back to
highest-score selection.

!!! tip

    Use this for classes with a well known ionization behaviour, for example when you want to keep
    the sodiated species of a class that ionizes poorly as protonated species.

#### Row handling mode

Defines what happens to the *remaining* annotations of a row when one of its lipid annotations was
removed:

- `Discard all annotations with lower score than removed annotation` (default) - keeps only
  annotations that scored better than the removed one.
- `Discard all annotations if any annotation of the row is removed` - clears the row completely.
- `Select remaining annotation with highest score, regardless of what was removed` - keeps the best
  remaining annotation.

#### Analysis type

The instrumental setup of the analysis: `LC-MS (reversed phase)` (default), `LC-MS (HILIC)`,
`Direct infusion`, or `Imaging`. The setting determines whether a retention time elution pattern is
expected for quality scoring.

#### Annotation duplicate scope

Defines which rows compete as duplicates:

- `Clear same annotation across all RTs` (default) - all rows carrying the same annotation compete,
  regardless of retention time.
- `Clear within RT tolerance` - only rows whose retention times are within the given tolerance
  compete, so genuinely separated isomers each keep their annotation. The embedded RT tolerance
  defaults to 0.03 min.

!!! tip

    Use `Clear within RT tolerance` for reversed-phase LC-MS data where the same lipid species can
    legitimately appear at several retention times, and `Clear same annotation across all RTs` for
    direct infusion or imaging data.

---

## Set preferred lipid annotation level {#set-lipid-annotation-level}

:material-menu-open: **Feature list methods → Annotation → Set preferred lipid annotation level**

Sets the preferred display level of existing lipid matches. A **species-level** label such as
`PC 36:2` gives the combined chain composition. A **molecular-species-level** label such as
`PC 16:0_20:2` gives the individual chain compositions when the fragment evidence supports
them. The underscore leaves their positions unspecified.

The module changes how existing evidence is displayed. Annotations supported at species level
retain their summed label when you choose **Molecular species level**.

### Parameters

#### Feature lists

The feature lists to process.

#### Annotation level

`Molecular species level` (default) or `Species level`.

{{ git_page_authors }}
