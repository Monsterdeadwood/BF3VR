# BF3VR State

Updated: 2026-08-25 after deeper Library/GitHub COLD recovery exposed substantial Aug 17-18 result lineage beyond the previously-normalized Two-Key state.

## STATUS
**ACTIVE — COLD RESULT RECOVERY.**

No new LIVE/BAT/DLL/oracle/probe is justified yet. Existing late BF3VR result artifacts remain unclassified and include experiments equivalent to or later than the previously proposed native-eye boundary observer.

## STRONGEST RECOVERED CAUSAL ANCHOR
**`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`**

Three-phase oracle:
- A: Frostbite stereo OFF.
- B: `DxDisplaySettings.stereoEnable=true`, NvAPI activation not forced.
- C: `stereoEnable=true` plus forced NvAPI `IsActivated=true`.

Causal result:
- B eye selections L/R = `0/0`, render-work ~1x control.
- C `nvSetEyeL=4079`, `nvSetEyeR=4079`.
- C `eyeOppositeSamePresent=7750`.
- draws/present ~2.00x control.
- clearDS/present ~2.00x.
- full RT binds/present ~1.99x.

Recorded verdict:
`TWO_KEY_NATIVE_SAMEFRAME_DUAL_EYE_STRONG_CANDIDATE`.

This is strong causal evidence that the tested BF3/VU renderer contains a native same-Present dual-eye scheduler path when BOTH Frostbite stereo enablement and the activated NV stereo gate are present.

It is not by itself a finished VR renderer proof.

## CRITICAL NEW RECOVERY: THE PREVIOUS CURRENT GATE HAD ALREADY BEEN TESTED
The previous GitHub gate was `NATIVE EYE BOUNDARY PROVENANCE`. Deeper corpus recovery shows that this line already continued after Two-Key.

Existing post-Two-Key lineage includes:
- `BF3VR_NATIVE_EYE_BOUNDARY_RESULT_20260818_031311`
- `BF3VR_HARDPATCH_SCHEDULER_LOCATOR_v0.1.0`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_034635.zip`
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260818_040514.zip`
- `BF3VR_NATIVE_EYE_PAIR_CAPTURE_v0.3.1_PATCH_WINDOWS_SAFE`
- later `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_133837.zip`

The output-capture result tree is known to contain `EYE_OUTPUT_NATIVE.log`, `SUMMARY_FIRST.txt`, scheduler source, VEXT logs and build/injection evidence.

Therefore another native-eye boundary/output/pair observer is **STOP PATH** until these existing results are recovered and classified.

## CRITICAL NEW RECOVERY: FULL VR RESULT LINEAGE EXISTS
Actual later integrated runtime result trees exist for:
- `BF3VR_FULL_VR_V42_RESULT_20260817_004216.zip`
- `BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip`
- `BF3VR_FULL_VR_V431_RESULT_20260817_011423.zip`
- `BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip`

Package/source lineage:
- `BF3VR_FULL_VR_v4.2_VISUAL_GEOMETRY_FIX_ONECLICK`
- `BF3VR_FULL_VR_v4.3_PROVEN_HEAD_RIGHT_VIEWMODEL_ONECLICK`
- `BF3VR_FULL_VR_v4.3.1_OBSERVER_CORE_FIX_ONECLICK`
- `BF3VR_FULL_VR_v5.0_REAL_GEOMETRY_STEREO_RIGHT_HAND_ONECLICK`

The later result trees include combinations of:
- `BF3VR_NATIVE.log`
- `BF3VR_XR64.log`
- `BF3VR_XR64.stderr.log`
- `FULLVR_STATUS.txt`
- `INJECT.log`
- VU logs
- `XR_EYE_CAPTURES`
- source snapshots
- postmortem notes.

Important: package names such as `PROVEN` or `REAL_GEOMETRY_STEREO_RIGHT_HAND` are not scientific verdicts. The actual result/status/log content remains to be recovered before promoting claims.

## KNOWN V4.0 RESULT
Earlier v4.0 run at `20260816_235950` is explicitly **PARTIAL**:
- OPENXR_SESSION=NO
- TARGET_SWAPCHAIN=NO
- CENTER_CAMERA=NO
- SCENE_DEPTH_SELECTED=NO
- CENTER_FRAME_PUBLISHED=NO
- VR_VISIBLE=NO
- SAME_TICK_DEPTH_STEREO=NO
- TEMPORAL_COHERENCE=NO
- RIGHT_CONTROLLER_ACTIONS=NO
- RIGHT_CONTROLLER_POSE=NO
- RIGHT_HAND_WEAPON_OFFSET_BOUND=NO
- RIGHT_ENGINE_AIM_BOUND=NO

This v4.0 verdict must NOT be projected onto v4.2/v4.3/v4.3.1/v5.0.

## ADDITIONAL LATE AUG 17 RESULTS EXIST
Corpus also preserves later v1.24 families including:
- `BF3VR_NATIVE_MVP_RESULT_V124_TRUE_STEREO_SHADOW_SAFE_run_v124_true_stereo_20260817_164231.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_INVVP_CLOSURE_20260817_172925.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_CAUSAL_FORCE_20260817_183956.zip`

The causal-force result is large (~249.64 MiB in the recovered inventory) and includes extensive XR eye captures. These must also be classified before declaring the native/full-VR lineage exhausted.

## PROVEN FOUNDATION — DO NOT REDISCOVER
- BF3/VU x86 D3D11 -> x64/OpenXR display path works.
- A historical handoff explicitly records real BF3 frames submitted to Quest/OpenXR; early v1.7 mono-in-VR was visually confirmed.
- CameraEntityData / TakeControl controls the actual BF3 camera.
- body-follow + HMD yaw/pitch/roll/XYZ works.
- head bone 45 hide works.
- true two-eye OpenXR projection infrastructure exists.
- main 0x160 / 352-byte camera packet and dependent matrix families were mapped.
- downstream PS/VS/CS inverse-VP/deferred families were identified.
- adjacent-frame AER is not coherent production stereo.
- `+0x2A3020` is not a full RenderView reentry.

## REVERSE-SDK STRUCTURAL MAP
JetSpeedBF3 is lineage/candidate evidence only, not retail address proof.

RenderViewDesc candidate:
- stereoSeparation `+0x64`
- stereoConvergence `+0x68`

RenderView candidate:
- viewMatrix `+0x200`
- projectionMatrix `+0x2C0`
- viewProjectionMatrix `+0x3C0`
- candidate size `0x480`

Use this only to interpret recovered runtime ownership/provenance. Never transplant old absolute addresses blindly.

## PRESERVED FALLBACK
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d`.

Depth reprojection remains fallback only. Do not run it while stronger native/full-VR result evidence remains unclassified.

## CURRENT FINALISTS
Not yet recomputed. The previous ranking is suspended until late-result recovery is complete.

Candidate architectural families to compare after recovery:
1. Two-Key native same-Present scheduler + captured native eye outputs.
2. Later FULL VR v4.2-v5.0 integrated branch.
3. late v1.24 true-stereo / INVVP / causal-force branch.
4. v2.3.4 color+depth reprojection fallback.

## CURRENT GATE
**RECOVER AND CLASSIFY THE LATEST EXISTING BF3VR RESULTS BEFORE ANY NEW LIVE.**

Required recovery targets:
1. V42/V43/V431/V50 `FULLVR_STATUS.txt` and related native/XR logs.
2. `V41_VISUAL_FAILURE_ROOT_CAUSE.txt`, `V42_CAMERA_REGRESSION_POSTMORTEM.txt`, `V431_FAILURE_POSTMORTEM.txt`, `V4_0_1_RESULT_REVIEW_AND_V41_FIX.txt`.
3. native-eye boundary/output/pair/ABI summaries.
4. late v1.24 true-stereo/INVVP/causal-force verdicts and eye captures.
5. user-visible headset observations tied to those exact runs.

After that: `SYNC -> classify PROVEN/FALSIFIED/SUPPORTED -> recompute finalists -> define one missing fact -> only then decide whether LIVE is justified`.

## NEXT
See `docs/NEXT.md` and `research/LATE_RESULT_RECOVERY_20260825.md`.
