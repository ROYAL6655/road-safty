# ROADGUARD SENTINEL — Verification & Testing Report

All results below reflect commands and live browser checks actually executed in this repository.

## Automated Build & Unit Checks
- **Python heuristic + tracker tests** (`vision-service/test_heuristic.py`): PASS (verified empty scene, bus-pedestrian crossing conflict, separated baseline, Track ID persistence across frames, and isolated tracker state per stream).
- **TypeScript strict check** (`npm.cmd run typecheck`): PASS (`0` errors).
- **Next.js 16 production build** (`npm.cmd run build`): PASS (`32` static/dynamic routes compiled via Turbopack).

## Live API & Route Verification
- **All 12 routes** (`/`, `/prediction`, `/digital-twin`, `/vision`, `/map`, `/rider`, `/pedestrian`, `/report`, `/engineering`, `/impact`, `/admin`, `/demo`): HTTP `200`.
- **Nominatim Geocoding** (`/api/geocode?q=Guindy+Chennai`): HTTP `200` (3 matches returned).
- **OSRM Safe Routing** (`/api/route-risk` IIT Madras → Velachery): `5.72 km`, `8 min`, `2` hazards within `140 m`, score `42/100`.
- **What-If Simulator** (`/api/simulate-intervention`): `baseline=84 → simulated=52 (delta=-32, provenance=simulated)`.
- **Duplicate Detection** (`/api/hazards/check-duplicate`): matched existing Pune wrong-side driving report.
- **Auth Guard**: unauthenticated `PATCH /api/hazards/*` and `PATCH /api/interventions/*` → HTTP `401`.
- **Field Verification Gate**: authenticated resolve without `fieldVerified` → HTTP `422`.
- **Login → Verify → Patch → Restore → Logout**: full signed `HttpOnly` cookie round-trip PASS.

## Live Browser Visual & Functional QA (`1280×800`)
- Verified all 5 road-safety background images (`/bg/*.jpg`) visibly rendered behind translucent panels after fixing `body` transparency + `.atmo-canvas` `z-index: 0`.
- Verified **real TensorFlow.js COCO-SSD WebGL** inference ran in `357–426 ms` on `chennai-daylight-crossing.jpg` with collision-aware labels and ego-vehicle hood false-positive filtering.
- Verified **working 9-language Indian switcher**: English → Hindi (`hi-IN`) → Tamil (`ta-IN`) persisted across route navigation (`/ → /pedestrian`), `0` console errors.
- Verified **dark-mode OpenStreetMap tiles** render with zero API-key watermarks.

## Known Limitations (Honest Scope)
- Bundled pan-India hazards, road segments, near-miss trajectories, and interventions are explicitly labeled **Demo** or **Test Plan**.
- Uncalibrated 2D images/videos do **not** output physical metre distances or calibrated TTC seconds.
- Smartphone GPS in Walker Safety (`/pedestrian`) cannot detect approaching vehicles in real time.
- Simulated What-If risk scores represent heuristic engineering projections, not verified crash reductions.
- Full end-to-end live YOLO/video inference requires starting the optional Python FastAPI service (`vision-service/requirements.txt`).
