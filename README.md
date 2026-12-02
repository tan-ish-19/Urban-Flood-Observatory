# Urban Flood Observatory

**23RAI303 – Machine Learning** · End-semester engineering project

**Project title:** Evidence-Aware Urban Flood Screening and Simulation-Based Planning Across Five Indian Cities

| Team member | Roll number | Email |
|---|---|---|
| Tanish Yella | BL.EN.U4RAE24056 | bl.en.u4rae24056@bl.students.amrita.edu |
| T. Yoshith Chowdary | BL.EN.U4RAE24055 | bl.en.u4rae24055@bl.students.amrita.edu |

**Instructor / supervisor:** Mr. Prakash Marimuthu

## What the project does

The local research application combines terrain, mapped drainage and rainfall for **902 supplied ward footprints** in Bengaluru, Chennai, Delhi, Hyderabad and Mumbai. It compares classifiers against historical satellite flood references, audits predictions using independently published Chennai points, and explores drainage interventions using SWMM simulations and budget constraints.

The implemented contribution is the integration of these evidence types with their limits exposed. It does not establish operational flood-alert reliability, field-calibrated intervention effectiveness or a new ML algorithm.

## Repository structure

```text
README.md                    Project overview and run instructions
PROJECT_INFO.docx            Completed course form, with the original questions
requirements.txt             Core application dependencies
requirements-lock.txt        Exact recorded application environment
setup.ps1 / run.ps1           Portable Windows setup and launch
code/
  Flood_Validation_Pipeline/  Main FastAPI app, Python modules, tests and local web UI
  original_scripts/          Original data collection and mapping history
data/
  source_inputs/             Small source weather and legacy tabular inputs
  runtime_archives/          Losslessly compressed saved data, models and results
  restore_artifacts.py       Checksum-verified restoration into the application
  DATASET_LINKS.md            Real provider URLs and optional raw-bundle instructions
  sample_*.csv               Small schema-preserving examples
results/                     Readable metrics, plots, maps, screenshots and provenance
paper/                       Latest five-page paper in DOCX and PDF
slides/                      Latest 17-slide presentation in PPTX and PDF
```

## Quick start on Windows

Use **Python 3.12**. Download this repository through **Code > Download ZIP**, extract it, then open PowerShell in the extracted repository folder. Do not run from inside the ZIP.

```powershell
.\setup.ps1
.\run.ps1 -Port 8004
```

Open **http://127.0.0.1:8004**. Use `/#research` for model comparison and `/#planning` for hydraulic planning. Stop the server using Ctrl+C. Use another port if 8004 is already occupied.

If PowerShell blocks local scripts, use this per-process invocation:

```powershell
powershell -ExecutionPolicy Bypass -File .\setup.ps1
powershell -ExecutionPolicy Bypass -File .\run.ps1 -Port 8004
```

Setup creates a repository-local `.venv`, installs the exact recorded dependencies, and restores supplied saved artifacts. **It does not retrain models or refresh data by default.** Internet is required to install dependencies. Local tables, geometry and saved results work without Earth Engine credentials. Map basemaps and optional web fonts may need internet.

The course's standard installation command is also supported for an already activated environment:

```powershell
pip install -r requirements.txt
python data\restore_artifacts.py
cd code\Flood_Validation_Pipeline
python -m uvicorn floodapp.server:app --host 127.0.0.1 --port 8004
```

Use `requirements-lock.txt` for model-compatible versions. Installing arbitrary newer scikit-learn versions may make saved joblib artifacts incompatible. Only load the model files shipped with this trusted project, not arbitrary downloaded pickle/joblib files.

## Data periods and features

Station weather from **2020–2025** supports exploration and event discovery. The separate classifier experiment matches **2000–2018** Global Flood Database (GFD) references to ERA5-Land historical rainfall. The satellite references supply training targets as well as evaluation labels on separate event groups.

The six base features are mean elevation, relative low-terrain share, mapped drainage density and trailing 1-, 3- and 7-day rainfall. The extended set adds NASADEM mean slope and GHSL built-surface fraction. Drain density measures mapped length rather than actual capacity. Built surface is not measured imperviousness.

The default screening map uses assumed terrain/drainage weights. Its scores are deterministic indices, not trained probabilities. Raw original geospatial inputs are optional for the saved-results demo; see `data/README.md` for full rebuilding.

## Main results

| Result | Saved value and interpretation |
|---|---|
| Accepted satellite-reference corpus | 18,729 ward-event records: 335 positive and 18,394 negative |
| Classifier comparison | Logistic Regression, Random Forest and Histogram Gradient Boosting; 18 predeclared configurations |
| Family-specific nested precision | 4.35%, 3.31%, 3.55%, respectively |
| Family-specific nested recall | 50.18%, 60.07%, 65.72%, respectively, at training-validation-selected thresholds |
| Complete nested selection procedure | AP 0.0649 vs 0.0211 prevalence baseline; precision 8.72%; recall 48.41% |
| Probability error | Brier 0.0237 vs 0.0217 baseline; lower is better |
| Protected Chennai crowd audit | Detects 14/51 flooded points and flags 3/18 explicitly dry points; precision 82.35%, recall 27.45% |
| Separate field-positive audit | Detects 4/12 high-water marks; no negative field points |
| SWMM emulator | Validation-selected Random Forest regressor, held-out R² 0.8863; alternative boosting R² 0.9489 |
| Pilot intervention | Under stated assumptions, one widening changes stress-scenario overflow from about 81.78 m³ to zero |

All three classifier families have weak positive precision under the recorded protocol. Recall depends on the threshold and is not uniformly near zero. Higher Chennai crowd precision does not establish better general performance: 73.91% of that small sample is positive and many flooded points are missed. The audit compares published point observations with ward scores, not representative ward-wide ground truth. No model was trained using these external point labels.

Historical satellite agreement alone was insufficient to establish reliable operational detection in this study. Missing hydraulic factors, source uncertainty, rare positives and spatial/temporal mismatch are plausible hypotheses rather than isolated causes. Representative field evidence could improve training and evaluation, but better predictions are not guaranteed. Simulator fidelity and numerically consistent routing do not prove physical intervention benefits.

## Reproduce and verify

Run commands from `code/Flood_Validation_Pipeline` using the root environment:

```powershell
cd code\Flood_Validation_Pipeline
..\..\.venv\Scripts\python.exe -m pytest -q
```

The original-input integrity test intentionally skips if the complete original-source bundle is absent. Tests that exercise APIs and saved models use the restored records. See `results/verification/` for the submission checks and the dated original test record.

Saved inputs permit rerunning the research benchmark and emulator without manufacturing new observations:

```powershell
..\..\.venv\Scripts\python.exe -m scripts.run_benchmark
..\..\.venv\Scripts\python.exe -m scripts.train_simulation_emulator
..\..\.venv\Scripts\python.exe -m scripts.evaluate_planning
```

These commands are expensive and replace dated generated outputs. Run them in a disposable copy and preserve the frozen submission artifacts. `scripts.run_benchmark` evaluates three outer/inner event-group folds, calibrates training scores, selects thresholds and saves predictions. `scripts.train_simulation_emulator` trains regression models only on simulated overflow targets.

Full spatial rebuilding requires the original data bundle:

```powershell
# From the repository root, after extracting original inputs as described in data/README.md
.\setup.ps1 -RebuildData
```

Remote recollection additionally needs your own Earth Engine access and project configuration. Credentials are not included. The original scripts in `code/original_scripts/` are retained as development history and contain original machine paths; they are not the portable application entry point.

## Preparing the project: 
Download this repository using Code → Download ZIP and extract it. Extract code.zip into the repository root so that the code/ folder appears. Keep all three data.zip.part* files beside Reassemble_Data.ps1. Run that script in PowerShell to recreate data.zip, then extract it into the repository root so that the data/ folder appears. Follow the setup instructions below.

## Results and paper traceability

See `results/README.md` for the script-to-output mapping and the distinction between retrospective classification, independent point audits and hydraulic scenarios. The original historical holdout was examined in prior project work and is reported as a historical audit rather than a fresh untouched test.

## Sources, attribution and public submission

See `data/DATASET_LINKS.md` and `data/ATTRIBUTION.md`. GFD material is CC BY-NC 4.0 and requires attribution. The Chennai reconstruction credits GCC SWD sheets extracted by @reclaimchennai. The downloaded official GCC raw layer has no explicit reusable licence in the retrieved metadata and is excluded from this public package. No blanket licence is asserted over third-party material.

The small display inputs and saved artifacts are included for academic assessment. The large original-input archive is prepared separately for the owner. Before sharing that optional archive, confirm source redistribution permissions and place its actual accessible Drive link in `data/DATASET_LINKS.md`. Do not add credentials or private configuration.

The paper and slides disclose AI assistance. Original code and source records remain in the project folder. Submission packaging changes are documented in `results/verification/PACKAGING_NOTES.md`.
