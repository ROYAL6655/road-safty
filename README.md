# RoadGuard AI

**IIT Madras CoERS Road Safety Hackathon 2027**  
**Theme:** Protecting Two-Wheeler Riders and Pedestrians

RoadGuard AI is an integrated, preventive road safety intelligence Proof of Concept that unites real-time rider awareness, explainable risk scoring, computer-vision conflict screening, smart hazard mapping, community triage, and authority analytics.

---

## Architecture Overview

```text
Next.js 16 App Router (React 19 + TypeScript + Tailwind CSS v4 + PWA)
├── /         Mission Control Overview (live KPIs & hotspot ranking)
├── /rider    Module A — Rider Safety Assistant (real GPS + labeled Simulation Mode)
├── /vision   Module B — AI Vision Risk Detection (YOLOv8n FastAPI + labeled sample demo)
├── /map      Module C — Smart Road Risk Mapping (Leaflet + OpenStreetMap + risk zones)
├── /report   Module D — Community Reporting & AI Triage (deterministic fallback included)
├── /admin    Module E — Authority Analytics Dashboard (Recharts + workflow + CSV export)
└── /api/*    REST API Routes (hazards, verify, classify, safety-events, analytics, vision)

Persistence Layer
├── Supabase PostgreSQL + Auth + Storage + RLS (`supabase/schema.sql`)
└── Automatic Local Persistent JSON Store fallback (`data/roadguard-store.json`)
    (works immediately out-of-the-box with zero API keys required)

Optional Computer Vision Microservice (`/vision-service`)
├── FastAPI + Ultralytics YOLOv8n (`person`, `bicycle`, `car`, `motorcycle`, `bus`)
└── Explainable 2D proximity / crossing-conflict heuristic (`risk_heuristic.py`)
```

---

## Quick Start (Local Demo)

```bash
cd roadguard-ai
npm install
npm run dev
```

Open `http://localhost:3000`. The app boots immediately with seeded sample corridor data around **IIT Madras / Sardar Patel Rd / Adyar (Chennai)** using the local persistent store.

### Optional: Connect Supabase PostgreSQL

1. Create a Supabase project and run [`supabase/schema.sql`](supabase/schema.sql) in the SQL Editor.
2. Copy `.env.example` to `.env.local` and set:
   ```env
   NEXT_PUBLIC_SUPABASE_URL=https://YOUR_PROJECT.supabase.co
   NEXT_PUBLIC_SUPABASE_ANON_KEY=...
   SUPABASE_SERVICE_ROLE_KEY=...
   ```
3. Restart `npm run dev` — RoadGuard AI automatically switches to Supabase.

### Optional: Start Python FastAPI YOLOv8n Vision Service

```bash
cd vision-service
python -m venv .venv
.venv\Scripts\activate      # Windows
# source .venv/bin/activate # macOS/Linux
pip install -r requirements.txt
uvicorn main:app --host 0.0.0.0 --port 8000 --reload
```

Set `VISION_SERVICE_URL=http://localhost:8000` in `.env.local`.  
When the service is offline, `/vision` honestly reports **Live Vision Service Offline** and lets judges explore the clearly labeled **Precomputed Sample Demo** frames.

### Optional: Enable LLM-Assisted Hazard Classification

Set `GEMINI_API_KEY=...` in `.env.local`. If unset or unreachable, `/api/hazards/classify` seamlessly falls back to the deterministic keyword + context classifier and exposes `classifierSource: "deterministic-fallback"`.

---

## Engineering Honesty & Safety Principles

- **No fabricated GPS telemetry:** Real Browser Geolocation API values only; displays *Sensor Null* when speed isn't provided by hardware. Simulation Mode is clearly labeled.
- **No fake ML outputs:** Never simulates YOLOv8n detections on uploaded user media. Offline demo frames are explicitly tagged `PRECOMPUTED SAMPLE DEMO`.
- **No overclaimed collision prediction:** Bounding-box proximity warnings are documented as 2D spatial heuristics, not calibrated 3D depth or collision-prediction systems.
- **Distraction-minimized riding UX:** Reminds users to configure limits before moving and never operate handheld screens while riding.
- **Explainable Risk Engine:** Every 0–100 hazard and rider risk score exposes its factor breakdown (`Reported Severity`, `Category Vulnerability`, `Visibility & Surface`, `Shared Exposure`, `Community Confidence`, `Age Decay`).

---

## Deployment

- **Frontend & API Routes:** Deploy root folder to **Vercel** (set env vars from `.env.example`).
- **Python Vision Service:** Deploy `vision-service/` using its included `Dockerfile` to Render, Railway, Fly.io, or Hugging Face Spaces.

---

## Verification

- `python vision-service/test_heuristic.py` — unit tests for 2D proximity conflict heuristic.
- `npm run typecheck` — strict TypeScript check.
- `npm run build` — Next.js 16 production build verification.
