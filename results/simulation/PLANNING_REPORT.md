# Flood planning implementation — 29 November 2026

The local system now includes evidence-separated flood screening, historical-reference ML, an independent observation audit, native EPA SWMM planning, budgeted intervention comparison and an interactive website. This is a completed computational prototype. It is not a field-calibrated drainage design or a demonstrated unique invention.

## Evidence and datasets

- Existing five-city ward, drainage, elevation, rainfall and map assets remain intact: 902 wards across Bengaluru, Chennai, Delhi, Hyderabad and Mumbai.
- The previous historical track uses GFD MODIS flood references, ERA5 rainfall, NASADEM terrain and GHSL built surface. The independently published Chennai crowd observations and high-water marks remain separate audit data.
- Official Greater Chennai Corporation acquisition contains 11,531 drain features. Missing topology, implausible dimensions/inverts and absent calibration prevent treating it as a validated city network. See engineering source audit.
- A CC BY 4.0 public reconstruction supplies a strict Chennai pilot: five nodes and four conduits, source ward 123. Credit: **GCC SWD sheets, extracted by @reclaimchennai**. Repository revision: 24d32e720368494b50b6fa617e5903a4d4a1aa46. Source: https://github.com/reclaimchennai/chennai-swd . Source sheet reconstruction has not been field reverified here.
- Source `flood_m` is distance to historically flooded streets, NOT observed flood depth. It is excluded from model fitting and hydraulic validation.
- New training data contains 18,040 simulator-derived rows. They never enter the verified-observation label file. That file remains empty.

## How the new workflow works

1. Preserve source provenance, hashes, quality gates and separate evidence classes.
2. Run EPA SWMM 5.2.4 through pinned swmm-toolkit 0.17.0 with CMS units. Numerical continuity gates assess solver consistency, not real-world accuracy.
3. Simulate 100 five-city scenario/action combinations and 320 coupled pilot runs (64 portfolios × five storms). Train four emulator families on the three design storm groups, selecting by excluded-design-storm log error. Evaluate on two held-out storm groups.
4. Optimise the worst design-scenario fractional overflow reduction under a credit budget. Five-city planning uses mixed-integer optimisation with one action per ward; the coupled pilot uses exhaustive search over 64 portfolios. Native SWMM replays check chosen mixed portfolios.
5. Compare before/after overflow using shared map scales and retain poor results, solver gaps, uninformative tests and assumptions in the website.

## Assumptions and interpretation

The five-city model assumes one independent representative outlet per ward. It does not reconstruct city drainage connectivity. Pipe dimensions, gradients, outlet behaviour, infiltration and intervention costs are declared assumptions. Real ward area, terrain and built-surface data inform proxy inputs. The pilot retains source dimensions, lengths and inverts, but assumes catchments, imperviousness, roughness, rainfall, storage and a free outfall. Tide, blockage, operational connectivity and calibration are unknown.
Rainfall scenarios are illustrative profiles, not certified return-period storms or universal worst cases. Costs are relative credits, not rupees or construction estimates. Overflow is unrouted SWMM node volume, not a two-dimensional flood depth or inundation extent. Raising ward elevation is not claimed as a tested intervention.

## ML comparison

Historical classification and hydraulic emulation answer different questions. The previous selected historical-reference classifier is Histogram Gradient Boosting, with Logistic Regression and Random Forest comparisons. Its independent evidence performance remains limited; new simulation scores do not replace that audit.
The new selected emulator is **Random Forest regression**, chosen only by design-group cross-validation. Histogram Gradient Boosting performs better on the held-out simulator storms, but changing the selected winner after seeing that test would invalidate the selection protocol.

| Emulator | Held-out MAE m³ | Held-out R² |
|---|---:|---:|
| Dummy median | 230,183.6 | -0.1414 |
| Ridge regression | 1,466,435.9 | -160.6064 |
| Random Forest regression | 71,694.1 | 0.8863 |
| Histogram Gradient Boosting regression | 32,279.5 | 0.9489 |

R² describes agreement with this simulator, not percentage flood prediction accuracy. Only five storm parameter combinations are represented; generalisation beyond them is unproven. Ridge failure is retained rather than hidden.

## Intervention results

For the source-backed pilot, a one-credit robust search selects widening conduit W123_C2 → W123_C1 from 1.27 m to 1.905 m, retaining its 0.182 m depth and 192.672 m source length. It costs approximately 0.223 assumed credits. Design-stress overflow falls from 81.78 m³ to zero in the model. This is a scenario finding, not construction advice.
Both original held-out pilot storms produce zero baseline overflow. They are uninformative for testing intervention benefit. A subsequent 30-cell sensitivity grid was frozen after selection, with no retuning; it is a post-selection diagnostic, not an untouched independent test.
The grid has 26 flood-generating cells out of 30. Simulated overflow reduction ranges from 12.73% to 100.00%; 0 cells worsen. These percentages describe only the declared pilot assumptions.
Twenty-five additional native SWMM replays check the five-city selected plans across all scenarios. The computational comparison covers robust, benefit/cost, screening priority, historical-reference ML priority and emulator-assisted policies. Small benefits under the fixed 100-credit budget remain visible.

## What is still required for a validated real system

Matched measured rainfall, outfall/tide, flow/depth time series and surveyed catchments/connectivity are needed. Calibrate on one set of events and validate on separate events. The paired-observation auditor rejects assumed labels and overlapping event groups. No measured pairs have been supplied, so field calibration remains pending.
The proposed contribution is a provenance-aware workflow joining independent evidence, source-quality filtering, physics simulation, ML emulation and budgeted intervention comparison. A literature comparison and external evaluation are required before claiming scientific novelty. Existing flood decision-support systems mean the combination alone does not prove uniqueness.

## Reproduction and artifacts

Run `./planning.ps1` from the project folder. Cached SWMM inputs/results are retained by hash. Source acquisitions and licenses are recorded under engineering_sources. Protocols, all candidate results, held-out predictions, native replay checks, the measurement template and test results are downloadable from the website. To launch: `./run.ps1 -Port 8004`, then open http://127.0.0.1:8004/#planning .

EPA model reference: https://www.epa.gov/water-research/storm-water-management-model-swmm .
