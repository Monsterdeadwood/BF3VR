# BF3VR

VR research archive for **Battlefield 3 / Venice Unleashed (Frostbite)**.

## Project status
**FROZEN / STOPPED.**

BF3VR is intentionally not an active research lane. Preserve the evidence and resume state; do not spend new LIVE budget here unless the project is explicitly reactivated.

## Start here if resuming
1. `docs/SYNC.md` — frozen cross-branch handoff
2. `docs/STATE.md` — preserved known state
3. `docs/GATES.md` — previous gates, all inactive while frozen
4. `docs/PROVEN.md` — retained camera/VU/PDB/NVAPI evidence
5. `docs/FALSIFIED.md` — closed tuning paths
6. `research/RESULT_INDEX.md` — result/artifact history

GitHub Issue #1 is closed as `not planned` while frozen.

## Preserved future direction
If explicitly resumed:
- STATE SYNC first
- do not repeat old F-key/NVAPI tuning
- start from the preserved retail/static + beta/PDB corpus
- map one exact retail camera/per-view constant-buffer or render-schedule owner
- only then reopen same-frame stereo with one serialized intrusive mutation

## Working model on future resume
`SYNC -> THINK -> KEEP/ADAPT/STOP -> BATCH HARVEST -> CONVERGE -> PROVEN/FALSIFIED -> NEXT GATE -> SYNC`

**PARALLELIZE EVIDENCE — SERIALIZE MUTATION.**

## Repository map
- `docs/` — frozen state and operating policy
- `research/` — Frostbite/VU/static/runtime evidence
- `experiments/` — preserved reproducible experiments
- `runtime/` — VR integration code/history
- `tools/` — project tooling
