# ROADGUARD SENTINEL

> **Predict Danger. Protect Lives. Engineer Safer Roads Across India.**  
> IIT Madras CoERS Road Safety Hackathon 2027 · Theme: **Protecting Two-Wheeler Riders and Pedestrians**

ROADGUARD SENTINEL is a pan-India, full-stack predictive road safety intelligence platform built around the five-stage lifecycle:

**`SENSE → PREDICT → WARN → ACT → VERIFY`**

## Modules & Routes

| Route | Stage | Purpose |
|---|---|---|
| `/` | Command Center | India-wide interactive dark-mode OSM map, state/region switcher, Nominatim search, radial Road Risk Index gauge, exposure meters, and bottom KPI strip. |
| `/prediction` | PREDICT | AI Predictive Near-Miss Engine with interactive HTML5 trajectory replay canvas, persistent Track IDs, intersection angles, conditional TTC/PET indicators, and scientific uncertainty labels. |
| `/digital-twin` | PREDICT / ACT | Road Digital Twin displaying India-wide risk-colored road segments + **What-If Safety Simulator** (A–F interventions with uncertainty bands & explicit `SIMULATED` provenance). |
| `/vision` | SENSE | Real on-device **TensorFlow.js COCO-SSD WebGL** inference on webcam streams, uploaded photos, and dashcam frames — plus optional **FastAPI YOLOv8n + Tracker** microservice (`/vision-service`). |
| `/map` | WARN | Safe Route Map with live **Nominatim** geocoding + **OSRM** road routing and point-to-polyline hazard scoring. |
| `/rider` | WARN | Automotive HUD with Indian circular red-ring speed-limit sign, real `watchPosition` GPS telemetry, audio alerts, Haversine hazard radar, and discreet GPX test playback. |
| `/pedestrian` | WARN | Accessible mobile-first Pedestrian Guardian with nearby unsafe crossings, Web Speech API voice guidance, offline caching, and honest limitation notices. |
| `/report` | SENSE | Citizen reporting across 14 Indian hazard categories, GPS/pin picker, evidence upload, **live duplicate detection**, and AI-assisted triage (deterministic fallback included). |
| `/engineering` | ACT / VERIFY | Auth-protected remediation workflow (`OPEN → VERIFIED → IN_PROGRESS → RESOLVED`), enforced **field-verification check**, before/after evidence, and immutable **Audit Log**. |
| `/impact` | VERIFY | Recharts analytics with state filter, time-of-day risk, department performance, CSV export, printable **PDF Audit Report**, and explicit provenance tags (`Observed`, `Estimated`, `Simulated`, `Demonstration`). |
| `/admin` | ACT / VERIFY | Preserved Authority Admin console & hazard remediation queue. |

## Quick Start (Zero Required API Keys)

```bash
npm install --legacy-peer-deps
npm run build
npm run start
```

Open `http://localhost:3000` (or double-click `start-roadguard.bat` on Windows).  
Officer Authority Sign-In demo PIN: **`2027`** (configurable via `AUTHORITY_DEMO_PIN`).

## Optional Integrations

- **Supabase PostgreSQL + Auth + Storage + RLS:** Run [`supabase/schema.sql`](supabase/schema.sql) and configure `.env.local` from `.env.example`.
- **FastAPI YOLOv8n Vision Service:** See [`vision-service/README.md`](vision-service/README.md) (`tracker.py` included for persistent Track IDs).
- **Gemini AI Classification:** Set `GEMINI_API_KEY` in `.env.local` (falls back deterministically when unset).

## Data Integrity & Limitations

- All records carry explicit provenance (`observed`, `estimated`, `simulated`, `demonstration`).
- Uncalibrated 2D footage never reports fabricated physical TTC or real-world metre distances.
- Simulated What-If improvements are never represented as verified crash reductions.
- Smartphone GPS in Pedestrian Guardian cannot detect every approaching vehicle.
