# BF3VR State

Updated: 2026-08-24 after cross-checking GitHub with preserved library evidence through 2026-08-18.

## STATUS
**ACTIVE — COLD/PASSIVE RESUME.**

The project was explicitly resumed on 2026-08-24. Do not start a new intrusive LIVE until the current native-eye boundary gate is exhausted from preserved evidence.

## LATEST STRONGEST RESULT
**`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`**

`BF3VR TWO-KEY NATIVE STEREO ORACLE v0.1.0` tested one causal question with three phases:

- A CONTROL: `DxDisplaySettings.stereoEnable=false`, NvAPI `IsActivated` not forced.
- B ENGINE: `stereoEnable=true`, NvAPI activation not forced.
- C FULL: `stereoEnable=true` plus forced NvAPI `IsActivated=true`.

No OpenXR, CameraEntity, AER or matrix patch was active in this oracle.

### Causal result
A and B remained effectively single-render:
- B eye switches L/R = `0/0`;
- B render-work ratios stayed approximately `1.00x` control.

C activated a qualitatively different scheduler:
- `nvSetEyeL=4079`
- `nvSetEyeR=4079`
- `eyeOppositeSamePresent=7750`
- `PhaseC_ForcedIsActivated=408`
- draws/present ~`2.00x` control
- clearDS/present ~`2.00x`
- fullRT/present ~`1.99x`

Recorded verdict:
`TWO_KEY_NATIVE_SAMEFRAME_DUAL_EYE_STRONG_CANDIDATE`.

### What this proves
In the tested VU/BF3 runtime, **both** Frostbite runtime stereo enablement and an activated NV stereo gate are jointly sufficient to make the renderer enter LEFT/RIGHT eye states inside the same Present interval while major render-work metrics approximately double.

This is strong causal proof of a **native same-Present dual-eye scheduler path**.

### What this does NOT yet prove
It does not yet prove that:
- the exact L/R color resources have been identified;
- those resources contain the final world images we want;
- both eye outputs share the exact same simulation/center-pose generation;
- the images have already been transported into OpenXR correctly.

Therefore do not call native stereo “finished” yet.

## SUPERSEDED PREVIOUS CURRENT GATE
The 2026-08-16 master handoff ended at prepared `v2.3.4 SERVER NONBLOCK FIX` typed-depth transport. That remains a viable fallback architecture, but it is **no longer the primary current gate** because the later 2026-08-18 two-key result exposed a stronger native same-frame renderer path.

Preserved exact v2.3.4 package identity:
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d`.

Do not run it before the native-eye path is falsified or becomes more expensive than the fallback.

## LATER BLOODHOUND / AUTOPSY EVIDENCE
Preserved corpus contains post-master-handoff BF3 work including:
- `RUN_FULL_AUTOPSY_V11_TURBO_20260817_053402`
- `BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260817_055341.zip`
- `...154628.zip`
- `...162841.zip`
- `...171519.zip`
- `...195110.zip`
- `...20260818_033428.zip`
- RenderView depth-oracle result families
- native-stereo gate result families
- `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_010418`
- `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`

One observed `FULL AUTOPSY v1.1.5 HARD RESUME` run successfully reused the exact static corpus, loaded VeniceEXT and launched the graphical client, but its runtime tracer injection failed in `Inject-Early.ps1` with repeated `IndexOutOfRangeException`. That is an infrastructure failure, not renderer falsification.

## PROVEN FOUNDATION — DO NOT REDISCOVER
- Venice Unleashed build 20939 / VeniceEXT 1.16.0 research baseline.
- x86 D3D11 -> x64 shared GPU -> OpenXR color transport.
- true two-eye OpenXR projection capability.
- `CameraEntityData -> CreateEntity -> Init -> TakeControl` camera authority.
- body-follow + HMD yaw/pitch/roll/XYZ.
- head bone 45 hide.
- 0x160 / 352-byte main camera packet and dependent matrix families.
- downstream PS/VS/CS inverse-VP/deferred families.
- AER can produce eye geometry but adjacent-frame eye pairing is not final stereo.
- `+0x2A3020` is not a full RenderView reentry.

## REVERSE-SDK STRUCTURAL MAP
Preserved JetSpeedBF3 reverse-SDK lineage gives a **candidate structure map**, not retail-runtime proof:

`RenderViewDesc`:
- `+0x00` transform
- `+0x48` fovY
- `+0x50` nearPlane
- `+0x54` farPlane
- `+0x58` aspect
- `+0x64` stereoSeparation
- `+0x68` stereoConvergence
- `+0x6C` viewportOffset
- `+0x74` viewportScale

`RenderView` candidate layout:
- `+0x000` RenderViewDesc
- `+0x080` dirtyFlags
- `+0x1F0` fovX
- `+0x200` viewMatrix
- `+0x240` viewMatrixTranspose
- `+0x280` viewMatrixInverse
- `+0x2C0` projectionMatrix
- `+0x300` viewMatrixAtOrigin
- `+0x340` projectionMatrixTranspose
- `+0x380` projectionMatrixInverse
- `+0x3C0` viewProjectionMatrix
- `+0x400` viewProjectionMatrixTranspose
- `+0x440` viewProjectionMatrixInverse
- candidate size `0x480`.

`GameRenderViewParams` candidate layout:
- `+0x000` current RenderView
- `+0x480` previous RenderView
- `+0x900` secondaryStreamingView
- `+0xD80` secondaryStreamingViewEnable
- `+0xD90` firstPersonTransform.

Use this only to interpret runtime provenance. Do not transplant old absolute addresses.

## CURRENT FINALISTS
1. **Native Two-Key same-Present renderer path** — PRIMARY.
2. Existing x86->x64 OpenXR shared-GPU bridge — integration destination once native L/R surfaces are identified.
3. v2.3.4 center-color+depth reprojection — FALLBACK only if native output capture fails or is unsuitable.

## CURRENT GATE
**NATIVE EYE BOUNDARY PROVENANCE**

`two-key scheduler PASS -> exact EYE_BOUNDARY caller chains -> exact L/R render-target/resource identities -> same simulation/center-pose correlation -> bind exact native L/R outputs to existing OpenXR transport`

## NEXT
See `docs/NEXT.md`.
