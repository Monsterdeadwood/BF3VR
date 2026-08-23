# BF3VR — CORPUS MANIFEST

Project status: **FROZEN / STOPPED**.

## Primary preserved handoff
`BF3VR_MASTER_HANDOFF_FULL_20260816.md`

Role:
- consolidated historical research/corpus
- contains exact result names, code snapshots, runtime logs and many per-artifact SHA-256 values
- use only after explicit project resume

The monolithic handoff is intentionally not copied into ordinary Git history as one giant blob.

## Important preserved families
- VeniceEXT CameraEntity / 6DoF experiments
- native MVP stereo/reentry/pairlock families
- OpenXR x64 visibility/bootstrap and game-feed takeover work
- NVAPI boot-gate experiments
- beta/PDB/reflection archaeology
- retail static / D3D11 constant-buffer census work

## Resume authority
1. `docs/SYNC.md`
2. `docs/STATE.md`
3. `research/RESULT_INDEX.md`
4. exact result evidence in the master handoff
5. donor/source inference

## Freeze rule
No new LIVE or broad analyzer is authorized merely because the historical corpus is large. On resume, choose one concrete retail camera/per-view or render-schedule target first and serialize the next mutation.
