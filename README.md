# BF3VR

VR research project for **Battlefield 3 / Frostbite 2 / Venice Unleashed / OpenXR**.

## Project status
**ACTIVE — COLD/PASSIVE RESUME.**

The project was explicitly resumed on 2026-08-24. No new intrusive LIVE should be built until preserved Aug 16-18 evidence is exhausted.

## Strongest current result
`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`

The Two-Key oracle showed that BF3/VU enters LEFT and RIGHT native eye states **inside the same Present interval** when both runtime gates are open:
- Frostbite `DxDisplaySettings.stereoEnable=true`
- NvAPI `IsActivated=true`

With only engine stereo enabled, eye switches remained 0/0 and render work stayed ~1x control. With both gates open, L/R states were 4079/4079, opposite-eye same-Present transitions were 7750, and draws/depth-clears/full-size-RT work approached ~2x control.

This is a strong causal native same-frame dual-eye scheduler candidate. Exact native L/R image resources still need provenance before calling stereo solved.

## Current gate
**NATIVE EYE BOUNDARY PROVENANCE**

`Two-Key scheduler PASS -> exact EYE_BOUNDARY caller chains -> exact native L/R RT/resource identities -> same simulation/center-pose proof -> copy exact native L/R outputs into the already-proven x86->x64 OpenXR transport`.

## Start here
1. `docs/STATE.md` — current truth
2. `docs/NEXT.md` — exact current gate and five-line preflight
3. `docs/PROVEN.md` — causal/native/camera/OpenXR facts
4. `docs/FALSIFIED.md` — dead paths
5. `docs/GATES.md` — current native-eye ladder
6. `docs/EXPERIMENTS.md` — experiment provenance through Aug 18
7. `docs/OPEN_QUESTIONS.md` — unresolved facts
8. `research/RESULT_INDEX.md` — result/artifact ledger
9. `research/HIGH_VALUE_TARGETS.md` — known offsets/structures
10. `docs/ENVIRONMENT.md` — paths/versions
11. `tools/TOOL_INDEX.md` — tool/package map
12. `docs/SYNC.md` / `research/CORPUS_MANIFEST.md` — older master-handoff provenance

## Proven foundation — do not rebuild
- CameraEntityData / TakeControl engine camera
- body-follow + HMD 6DoF
- x86 D3D11 -> x64 shared GPU -> OpenXR transport
- real two-eye OpenXR projection capability
- main 0x160 / 352-byte camera packet
- downstream inverse-VP/deferred camera families
- native same-Present eye scheduler when both Two-Key gates are open

## Primary next operation
**COLD HARVEST**, not a new DLL.

Mine preserved Bloodhound/Autopsy/Native-Stereo/Two-Key artifacts for:
- SetActiveEye caller/stack provenance
- RTV/texture identity around EYE_BOUNDARY
- dimensions/format/samples
- same-Present draw ranges
- RenderView/GameRenderViewParams pointers
- same simulation/center-pose correlation.

If existing artifacts already close that, skip a new runtime observer and go directly to the native-L/R -> OpenXR bridge.

## Fallback
The previous depth-reprojection line is preserved:
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d`.

It is no longer the primary gate because the later native Two-Key result is stronger.

## Do not repeat
- alternating game-frame AER as final stereo
- `+0x2A3020` as full RenderView
- CameraEntity rediscovery
- View-only matrix surgery
- dedicated-server PDB byte transfer
- old F-key tuning loops
- broad Total Recon before the exact boundary question is exhausted
- depth-reprojection work before native resource capture is tested to completion

**PARALLELIZE EVIDENCE — SERIALIZE MUTATION.**
