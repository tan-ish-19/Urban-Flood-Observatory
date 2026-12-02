# Evidence-aware flood research update

Generated 26 November 2026, 08:48 UTC.

## What is implemented

The local five-city application now compares Logistic Regression, Random Forest and
Histogram Gradient Boosting against a prevalence baseline. Eighteen predeclared
candidate configurations compare the original six features with an eight-feature
set adding NASADEM mean slope and GHSL built-surface fraction. All 902 ward footprints
have context measurements at 2000,2005,2010 and 2015 epochs.

The selected research model is **Histogram Gradient Boosting**, configuration
`context:boosting-medium`. It won by mean grouped development cross-validation average
precision (0.1636), with no use of historical or
independent audit outcomes for selection. This is a selection criterion, not proof
of universal superiority. Its validation-selected research threshold is
0.034274.

## Data and evidence

Original accepted satellite references remain 18,729. The protected Chennai interval
is 1–3 December 2015, with a 24 November–10 December guard. Excluding its entire transitive
source-event group removes 422 rows. The remaining
development set has 12779 rows in
21 groups. The historical audit retains
5528 rows from the previously inspected holdout.

The published independent source supplies 95 crowd point observations. 69 match project
ward footprints (51 positive, 18 reported dry), across 51 wards. The 12 separate published
field-survey high-water marks all fall inside 12 project wards and are all positive.
The publication's original footprint included 72 crowd points, while the supplied
project footprints include 69. No points were snapped or forced inside.

Dry points never become whole-ward negatives. Field-positive points cannot estimate
precision, specificity or ROC AUC. No independent observation enters training. The
original verified ward-label file remains empty. Point/ward spatial-target mismatch,
event timing uncertainty and one-event sampling limit all external conclusions.

## Evaluation results

The nested outer folds evaluate the entire model-selection/calibration/threshold
procedure on excluded event groups. Its pooled AP is
0.0649, compared with the fold-specific
prevalence baseline AP 0.0211. The descriptive
event-group bootstrap 95% interval is
[0.026915936995668244, 0.15774921056930444].

At each fold's validation-selected threshold, positive precision is
8.72% and recall
48.41%. Its Brier score
0.0237 remains worse than the baseline
0.0217. Sigmoid calibration therefore does not establish
good out-of-event probability quality. Scores are calibrated to a reference target,
not independently verified flood probabilities.

On the same historical held-out rows, ranking AP changes from 0.0303
to 0.1464, and ROC AUC from 0.8483 to 0.9243.
This is a historical comparison, not a fresh independent test. At the selected new
threshold it catches 35/35 positive references
with 1442 false positives. Improved ranking does not establish
improved alert precision. Fixed 0.5 metrics are retained separately in the JSON.

The independent crowd audit detects 14/51
positive points, with 3 false-positive dry points.
Precision is 82.35%, recall 27.45%, ROC AUC
0.5545. Positives are already 73.91%
of the audited point sample, so high precision or AP alone should not be overinterpreted.
The field-positive audit detects
4/12 locations.
**Reliable flood alerts and five-city verified accuracy remain unestablished.**

Spatial-block/event and excluded-city diagnostics are included in the JSON and UI.
They are descriptive checks of the selected candidate, with previously examined
historical events. Some city partitions lack both classes and remain unevaluable.

## Website and practical contribution

The Model comparison page shows algorithms, candidate settings, source provenance,
external point maps, excluded-event maps, selected-model historical scenarios,
permutation importance, survey-priority evidence gaps, readiness gates and downloads.
Grey wards retain unknown/unavailable evidence. Model-map colours scale within a
view and popups retain actual reference-score values.

Proposed solutions remain explicit drainage/storage screening assumptions. Their
before/after maps do not establish physical flood reduction. Drain diameters,
invert/outfall levels, connections, storm hydrographs and calibrated hydraulic
simulation are still required for construction-ready solutions.

The targeted prior-work review finds existing RTFF/SDSS, CFLOWS and UFIS systems with
overlapping features. The candidate contribution is the reproducible, evidence-aware
five-city research integration. No first-of-kind or novel-algorithm claim is made.

## Reproduce

```powershell
.\.venv\Scripts\python.exe research_20261126\collect_published_chennai_evidence.py
.\.venv\Scripts\python.exe -m scripts.collect_context_features
.\.venv\Scripts\python.exe -u -m scripts.run_benchmark
.\.venv\Scripts\python.exe -m scripts.summarise_benchmark
.\.venv\Scripts\python.exe -m pytest -q
.\run.ps1 -Port 8002
```

The frozen protocol records candidate settings, input hashes, event groups and
selection rules. Original model/evaluation/reference labels are preserved. SciPy 1.16.3
from the official PyPI binary wheel repaired a Windows Application Control block in
the old SciPy 1.18.1 environment. No Windows security setting was changed.

## Primary sources

- Karmegam et al.(2021): https://doi.org/10.1186/s40677-021-00195-x . Published crowd
  supplementary data and separate field-survey Table 1. Article CC BY 4.0, attribution
  and third-party conditions apply. Raw files, hashes, coordinates and provenance are cached.
- Global Flood Database: https://developers.google.com/earth-engine/datasets/catalog/GLOBAL_FLOOD_DB_MODIS_EVENTS_V1 , Cloud to Street / DFO, Tellman et al.(2021),CC BY-NC 4.0.
- ERA5-Land: https://developers.google.com/earth-engine/datasets/catalog/ECMWF_ERA5_LAND_DAILY_AGGR , ECMWF/Copernicus.
- NASADEM: https://developers.google.com/earth-engine/datasets/catalog/NASA_NASADEM_HGT_001 .
- GHSL: https://developers.google.com/earth-engine/datasets/catalog/JRC_GHSL_P2023A_GHS_BUILT_S , European Commission/JRC.

Read prior_work_review.json and evidence_source_inventory.json for the targeted
source review, acquisition limits and existing related systems.
