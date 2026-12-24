# ROADGUARD SENTINEL — Architecture Documentation

## System Overview

```text
Client (Next.js 16 App Router · React 19 · TypeScript · Tailwind CSS v4 · PWA)
├── Multi-Layer Atmospheric Background Engine (`AtmosphereBackdrop.tsx`)
├── 9-Language Indian Localization Context (`I18nProvider.tsx` + `src/lib/i18n.ts`)
├── Interactive Geospatial Layer (Leaflet + Free OpenStreetMap + OSRM + Nominatim)
├── On-Device ML Vision Layer (`@tensorflow/tfjs` + `@tensorflow-models/coco-ssd` WebGL)
└── Data Visualizations (Recharts)

Server Layer (Next.js API Routes — Zero Required API Keys)
├── /api/hazards (+ /[id], /[id]/verify, /classify, /check-duplicate)
├── /api/road-segments & /api/simulate-intervention (What-If counterfactual model)
├── /api/near-miss (GET/POST potential conflict trajectories)
├── /api/interventions (+ /[id] with HTTP 422 field-verification enforcement)
├── /api/audit-logs (Immutable authority action log)
├── /api/route-risk (OSRM polyline + equirectangular point-to-segment distance)
├── /api/geocode (OpenStreetMap Nominatim India-scoped search)
├── /api/impact & /api/analytics
├── /api/vision/{health,analyze,analyses}
└── /api/auth/{login,logout,me} (HMAC-SHA256 signed HttpOnly cookies)

Persistence Layer (Hybrid Zero-Friction Fallback)
├── Primary (Optional): Supabase PostgreSQL + Auth + Storage + RLS (`supabase/schema.sql`)
└── Automatic Local Fallback: `data/sentinel-store.json` (persistent across restarts)

Optional Vision Microservice (`/vision-service`)
├── FastAPI + Ultralytics YOLOv8n (`person, bicycle, car, motorcycle, bus, truck`)
├── `CentroidTracker` (per-stream isolated tracking IDs & trajectory histories)
└── `risk_heuristic.py` (2D bottom-center proximity & IoU screening)
```

## Security Model
- `PATCH`/`DELETE` hazard mutations and `POST`/`PATCH` intervention mutations verify HMAC-SHA256 signed `HttpOnly` session cookies (`SameSite=Lax`, `Secure` enabled automatically over HTTPS).
- Marking an intervention `RESOLVED` is rejected server-side (`HTTP 422`) unless `fieldVerified === true` and officer notes are supplied.
- All environment secrets stay server-side only (never `NEXT_PUBLIC_*` except public Supabase URL/anon key).
