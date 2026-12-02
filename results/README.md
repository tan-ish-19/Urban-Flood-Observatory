# Results and reproduction map

The files here expose the main reported evidence directly. Large/full records are losslessly preserved in `data/runtime_archives` and restored under `code/Flood_Validation_Pipeline` for execution. Original-source URLs and exclusions are in `data/ATTRIBUTION.md`.

| Evidence / figure | Saved records | Producing code in main application |
|---|---|---|
| Unified 902-ward features and screening maps | restored outputs/ward_features.csv, maps/*.svg | scripts.build_data; floodapp.data; scripts.export_maps |
| Initial satellite-reference forest | classification/initial_random_forest_evaluation.json | scripts.train_model --label-mode satellite_reference |
| Three-family nested comparison | classification/benchmark_evaluation.json and benchmark_protocol.json | scripts.run_benchmark; floodapp.benchmark |
| External Chennai audits | independent_validation/*.csv | floodapp.independent; scripts.run_benchmark |
| Radar candidates | restored outputs/bengaluru_candidate_regions.* | scripts.validate_event (Earth Engine) |
| Simulation catalogue | restored planning_20261129/simulation_labels.csv | scripts.run_planning_catalog |
| Connected Chennai pilot | restored planning_20261129/pilot_catalog.json | scripts.run_engineering_pilot |
| Regression emulation | simulation/emulator_evaluation.json | scripts.train_simulation_emulator |
| Budgeted planning / sensitivity | simulation/planning_evaluation.json and pilot_stress_sweep.csv | scripts.evaluate_planning; floodapp.planning |
| Paper maps and bar figure | maps/prediction_maps.png, screening_maps.png, family.png | code/report_assets/ scripts using the saved records |
| Presentation charts | embedded native chart workbooks in slides/*.pptx | values from benchmark_evaluation.json and emulator_evaluation.json |

Main interpretation: family-specific operating precision is low, with threshold-dependent recall. The complete nested selection procedure achieves AP 0.0649 versus 0.0211 baseline, but weak probability quality and limited external detection remain. Do not combine nested, historical-audit, point-audit and simulator metrics into one accuracy value. The historical holdout had been examined previously and is labelled accordingly.

Independent point labels never enter training or model selection. Simulator outputs never become observed flood labels. The original and submission verification records describe software behaviour, not field reliability.
