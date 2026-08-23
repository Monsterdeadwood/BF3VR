# BF3VR State

## Status
**FROZEN / STOPPED.** BF3VR is intentionally not an active research lane.

## Previous visible gate
Same-frame coherent stereo and single-authority camera behavior. This gate is preserved for future resume but currently consumes no research budget.

## Preserved known state
- Venice Unleashed research baseline: client build 20939, VeniceEXT 1.16.0.
- CameraEntity / LinearTransform control is available through VeniceEXT and can move/rotate the game camera.
- Experimental runs reached duplicated/two-eye output, but several variants behaved as flat duplication or produced divergent weapon images.
- Pair-pose latch / eye-only stereo variants were tested; old F-key tuning variants did not produce a correct final match and should not be repeated blindly.
- NVAPI startup work showed that the game queried stereo enable state at boot in the tested oracle; post-start toggling did not change the observed schedule.
- Beta/PDB archaeology produced ~12,851 FieldInfo candidates, ~1,313 validated classes and ~7,262 fields.
- Preserved future direction: retail static RE -> exact camera/per-view constant buffer / renderer ownership -> same-frame reentry, not more broad tuning.

## Resume protocol
1. STATE SYNC first.
2. Do not repeat closed F-key/NVAPI tuning experiments.
3. Start from the preserved static/PDB corpus and map one exact retail camera/per-view or schedule target.
4. One intrusive mutation at a time only after a concrete target exists.
5. Preserve known-good baselines.

See `docs/SYNC.md` for the frozen cross-branch snapshot.
