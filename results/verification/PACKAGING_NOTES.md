# Submission packaging changes

The original `C:/Tanish/ML_Project` source folder remains unchanged. The submission copy contains these explicit portability changes:

1. Main application's default SOURCE directory now resolves to repository `data/source_inputs`; FLOOD_SOURCE_DIR remains supported.
2. Root setup and run wrappers use the root `.venv`, restore checksum-verified archives and do not rebuild or retrain by default.
3. The original input-integrity test skips when the optional full source bundle is absent, with an explicit reason. It still verifies original bytes and hashes when the bundle is present.
4. The planning PowerShell wrapper invokes scripts as modules so package imports work from the application directory.
5. Original development documentation is retained as README_ORIGINAL.md. The root README supersedes its historical status/launch instructions for this package.
6. Original report-generation and legacy scripts retain their historical machine paths. Portable figure reproduction helpers are supplied in code/report_assets. Regenerate reports intentionally after reviewing those source paths.
7. Runtime data, caches, source-backed pilot reconstruction and exact model bytes are losslessly compressed under data/runtime_archives. The official GCC full raw layer and third-party source PDFs/web pages/spreadsheets are excluded; their provenance and derived results remain.

No training targets or reported numerical results were changed during packaging. Dated research/planning manifests remain historical records and may refer to excluded source materials or pre-packaging source hashes. The runtime archive manifest records the actual shipped bytes.
