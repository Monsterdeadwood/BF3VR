# BF3VR

VR research project for **Battlefield 3 / Frostbite 2 / Venice Unleashed / OpenXR**.

## Project status
**ACTIVE — COLD RESULT RECOVERY.**

The project has substantial preserved Aug 17-18 runtime evidence that is later than the previously-normalized native-eye boundary gate. No new intrusive LIVE/BAT/DLL/oracle/probe is justified until those late results are recovered and classified.

## Strongest recovered causal anchor
`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`

The Two-Key oracle showed that BF3/VU enters LEFT and RIGHT native eye states **inside the same Present interval** when both runtime gates are open:
- Frostbite `DxDisplaySettings.stereoEnable=true`
- NvAPI `IsActivated=true`

With only engine stereo enabled, eye switches remained 0/0 and render work stayed ~1x control. With both gates open, L/R states were 4079/4079, opposite-eye same-Present transitions were 7750, and draws/depth-clears/full-size-RT work approached ~2x control.

This is strong causal evidence for a native same-Present dual-eye scheduler path. It is not by itself a finished VR renderer proof.

## Critical recovery finding
The old current gate, **NATIVE EYE BOUNDARY PROVENANCE**, has already been continued by preserved experiments and must not be repeated blindly.

Known post-Two-Key lineage includes:
- `BF3VR_NATIVE_EYE_BOUNDARY_RESULT_20260818_031311`
- `BF3VR_HARDPATCH_SCHEDULER_LOCATOR_v0.1.0`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_034635.zip`
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260818_040514.zip`
- `BF3VR_NATIVE_EYE_PAIR_CAPTURE_v0.3.1_PATCH_WINDOWS_SAFE`
- later `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_133837.zip`

There is also later integrated FULL VR lineage:
- `BF3VR_FULL_VR_V42_RESULT_20260817_004216.zip`
- `BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip`
- `BF3VR_FULL_VR_V431_RESULT_20260817_011423.zip`
- `BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip`

And late v1.24 branches including true-stereo / INVVP / causal-force result families.

Package names containing words such as `PROVEN` or `REAL_GEOMETRY_STEREO_RIGHT_HAND` are **not scientific verdicts**. Actual `FULLVR_STATUS.txt`, native/XR logs, captures, postmortems and headset observations must be classified before any claim is promoted.

## Current gate
**RECOVER AND CLASSIFY THE LATEST EXISTING BF3VR RESULTS BEFORE ANY NEW LIVE.**

Required recovery targets:
1. V42/V43/V431/V50 `FULLVR_STATUS.txt` and related native/XR logs.
2. `V41_VISUAL_FAILURE_ROOT_CAUSE.txt`, `V42_CAMERA_REGRESSION_POSTMORTEM.txt`, `V431_FAILURE_POSTMORTEM.txt`, `V4_0_1_RESULT_REVIEW_AND_V41_FIX.txt`.
3. native-eye boundary/output/pair/ABI summaries.
4. late v1.24 true-stereo/INVVP/causal-force verdicts and eye captures.
5. user-visible headset observations tied to those exact runs.

After recovery:
`SYNC -> classify PROVEN/FALSIFIED/SUPPORTED -> recompute finalists -> define one missing fact -> only then decide whether LIVE is justified`.

## Proven foundation — do not rebuild
- BF3/VU x86 D3D11 -> x64/OpenXR display path works
- historical real BF3 frames reached Quest/OpenXR; early mono-in-VR was visually confirmed
- CameraEntityData / TakeControl controls the actual BF3 camera
- body-follow + HMD yaw/pitch/roll/XYZ works
- head bone 45 hide works
- true two-eye OpenXR projection infrastructure exists
- main 0x160 / 352-byte camera packet and dependent matrix families were mapped
- downstream inverse-VP/deferred camera families were identified
- native same-Present dual-eye scheduler path exists when both Two-Key gates are open
- adjacent-frame AER is not coherent production stereo
- `+0x2A3020` is not a full RenderView reentry

## Preserved fallback
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d`.

Depth reprojection remains fallback only while stronger native/full-VR result evidence is still unclassified.

## Start here
1. `docs/STATE.md` — current truth
2. `docs/NEXT.md` — exact recovery gate
3. `research/LATE_RESULT_RECOVERY_20260825.md` — late-result recovery map
4. `docs/PROVEN.md` — accepted foundation
5. `docs/FALSIFIED.md` — dead paths
6. `docs/EXPERIMENTS.md` — experiment provenance
7. `research/RESULT_INDEX.md` — result/artifact ledger
8. `research/HIGH_VALUE_TARGETS.md` — known offsets/structures
9. `docs/ENVIRONMENT.md` — paths/versions
10. `tools/TOOL_INDEX.md` — tool/package map
11. `docs/SYNC.md` / `research/CORPUS_MANIFEST.md` — accumulated handoff provenance

## Do not repeat
- another native-eye boundary/output/pair observer before late-result recovery
- alternating game-frame AER as final stereo
- `+0x2A3020` as full RenderView
- CameraEntity rediscovery
- View-only matrix surgery
- dedicated-server PDB byte transfer
- old F-key tuning loops
- broad Total Recon before the exact recovered-result question is exhausted
- depth-reprojection work before native/full-VR result lineage is classified

**PARALLELIZE EVIDENCE — SERIALIZE MUTATION.**
