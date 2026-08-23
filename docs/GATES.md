# BF3VR — GATES

## Project status
**FROZEN / STOPPED.** No active gate is consuming research effort.

## Preserved previous gates

### G0 — Evidence consolidation
Preserved beta/PDB, VeniceEXT, NVAPI and runtime findings remain available for future resume.

### G1 — Same-frame coherent stereo
Previous PASS target: both eyes from one latched simulation/HMD pose with distinct per-eye offsets/projection; no flat duplication, eye swap or weapon divergence caused by temporal scheduling.

### G2 — Single authoritative camera pose
Previous PASS target: engine camera applies body/HMD rotation exactly once; eye-only stereo adds only eye separation/projection, not a second head rotation.

### G3 — Stable render-path integration
Previous PASS target: stereo survives map/load transitions and preserves expected shadows/post effects.

### G4 — Controller aim / weapon separation
Previous PASS target: controller-derived weapon aim remains independent from HMD camera while stereo stays coherent.

## CURRENT GATE
**NONE while frozen.**

## Resume condition
Only reopen when the project is explicitly resumed. First step must be `docs/SYNC.md`, followed by one concrete retail camera/per-view or render-schedule target. Do not restart broad stereo tuning.
