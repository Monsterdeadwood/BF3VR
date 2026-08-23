# BF3VR

Research and development repository for VR integration in **Battlefield 3 / Venice Unleashed (Frostbite)**.

This repository tracks camera control, stereo rendering, OpenXR pose integration, rendering-path research, controller aiming, and reproducible experiments.

## Working model

`SYNC -> THINK -> KEEP/ADAPT/STOP -> BATCH HARVEST -> CONVERGE -> PROVEN/FALSIFIED -> NEXT GATE -> SYNC`

Principle: **parallelize evidence, serialize mutation**.

## Repository map

- `docs/STATE.md` — synchronized project state
- `docs/PROVEN.md` — verified findings
- `docs/FALSIFIED.md` — disproven paths
- `docs/GATES.md` — blockers and acceptance criteria
- `docs/ROADMAP.md` — route to playable VR
- `research/` — Frostbite/VU/static/runtime research
- `experiments/` — reproducible probes
- `runtime/` — VR integration code
- `tools/` — project tooling

## Scope

Primary near-term objective: stable coherent stereo and correct camera behavior. Weapon/hand work remains secondary until the rendering path is clean.
