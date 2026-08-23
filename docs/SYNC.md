# BF3VR — STATE SYNC

Snapshot imported: 2026-08-23

## PROJECT STATUS
**FROZEN / STOPPED.** BF3VR is not an active research lane right now. Do not spend new LIVE budget here unless the project is explicitly resumed.

## LATEST RESULT
- The preserved state includes VeniceEXT CameraEntity control, retail/static archaeology, NVAPI stereo boot-path work, beta/PDB reflection harvesting, and multiple stereo scheduling experiments.
- No later result has reopened BF3VR as an active blocker relative to FC2VR, CSGOVR, and Crysis2VR.

## PROVEN
- Venice Unleashed research baseline used build 20939 with VeniceEXT 1.16.0.
- CameraEntity/LinearTransform control is available through VeniceEXT and can move/rotate the game camera.
- Beta/PDB archaeology produced a substantial reflection corpus (~12,851 FieldInfo candidates, ~1,313 validated classes, ~7,262 fields).
- NVAPI stereo enable state is queried at startup in the tested boot path; toggling it after startup did not change the observed stereo schedule.
- HMD-driven camera movement can reach the game camera in tested VEXT/native experiments.

## FALSIFIED / CLOSED
- Treating post-start NVAPI enable toggles as sufficient to change the stereo schedule: rejected in the tested oracle.
- Flat duplication to both eyes as a final stereo solution: rejected.
- Repeating the earlier F-key tuning family without a new concrete target: closed.

## CURRENT FINALISTS
Preserved only for future resume:
1. Retail render/static RE -> exact camera/per-view constant-buffer path.
2. Engine camera authority + same-frame eye-only reentry/schedule path.

## CONCRETE TARGETS
- VEXT CameraEntity / LinearTransform ownership path.
- Retail camera constant-buffer / renderer ownership: still OPEN at freeze time.
- Same-frame stereo reentry/scheduling target: still OPEN at freeze time.

## CURRENT GATE
**NONE while frozen.** Previous visible gate was same-frame coherent stereo, but it is intentionally not consuming research effort now.

## NEXT IF RESUMED
1. STATE SYNC first; do not repeat old stereo tuning runs.
2. Start from retail static RE and the preserved beta/PDB corpus.
3. Map an exact retail camera/per-view CB or render-schedule owner before any intrusive mutation.
4. Resume same-frame stereo only from a concrete target.

## METHOD ALREADY USED
- VeniceEXT camera-control experiments.
- Native bridge / pair-pose latch variants.
- NVAPI startup oracle.
- Beta/PDB reflection archaeology.
- Retail static RE and GPU/runtime observation.

## HARD CONSTRAINTS
- Project remains frozen until explicitly resumed.
- Preserve known-good baselines and do not repeat closed experiments.
- Parallelize evidence, serialize mutation if work resumes.
