# BF3VR — LATE RESULT RECOVERY MAP — 2026-08-27

Purpose: normalize the latest recovered BF3VR evidence before any new runtime work. This file distinguishes actual RESULT contents from package names and inventory-only provenance.

## Scientific rule
A package name is not a verdict. `FULLVR_STATUS.txt`, native/XR logs, eye captures, postmortems and headset observations outrank labels such as `PROVEN` or `REAL_GEOMETRY_STEREO_RIGHT_HAND`.

## A. Two-Key causal anchor — verdict recovered
Artifact: `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`.

Recovered verdict: `TWO_KEY_NATIVE_SAMEFRAME_DUAL_EYE_STRONG_CANDIDATE`.

Phase C with Frostbite `stereoEnable=true` plus forced NvAPI `IsActivated=true` produced:
- LEFT eye selections: 4079
- RIGHT eye selections: 4079
- opposite-eye same-Present transitions: 7750
- draws/present ~2.00x control
- depth clears/present ~2.00x control
- full RT binds/present ~1.99x control

Control phase with Frostbite stereo enabled but without forced NvAPI activation produced no L/R eye switches and approximately 1x render work.

**Classification: PROVEN causal scheduler fact.** The tested BF3/VU renderer has a native same-Present dual-eye scheduler path when both gates are open. This does not by itself prove correct native eye image ownership or finished VR output.

## B. Post-Two-Key native-eye sequence — artifacts exist, detailed verdict recovery still pending
Known lineage:
- `BF3VR_NATIVE_EYE_BOUNDARY_RESULT_20260818_031311`
- `BF3VR_HARDPATCH_SCHEDULER_LOCATOR_v0.1.0`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_034635.zip`
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260818_040514.zip`
- `BF3VR_NATIVE_EYE_PAIR_CAPTURE_v0.3.1_PATCH_WINDOWS_SAFE`
- later `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_133837.zip`

The output-capture result inventory is confirmed to contain:
- `EYE_OUTPUT_NATIVE.log`
- `SUMMARY_FIRST.txt`
- `scheduler_oracle.cpp`
- VEXT logs
- injection/build evidence
- eye-capture directory.

**STOP RULE:** do not build another native-eye boundary/output/pair/ABI observer until these existing result contents have been recovered and classified.

## C. FULL VR v4.x/v5.0 sequence

### C1 — v4.0 known infrastructure failure
Run `20260816_235950` was explicitly `PARTIAL` and did not reach the intended runtime path. This result must not be projected onto later versions.

### C2 — v4.2 RESULT recovered and classified
Artifact: `BF3VR_FULL_VR_V42_RESULT_20260817_004216.zip`.

Actual `FULLVR_STATUS.txt` verdict:
`VERDICT=FULL_VR_LIVE_STABLE_RIGHT_HAND`.

Recovered YES fields:
- OPENXR_SESSION
- TARGET_SWAPCHAIN
- CENTER_CAMERA
- SCENE_DEPTH_SELECTED
- CENTER_FRAME_PUBLISHED
- VR_VISIBLE
- SAME_TICK_DEPTH_STEREO
- TEMPORAL_COHERENCE
- PROJECTION_CLOSURE
- RIGHT_CONTROLLER_ACTIONS
- RIGHT_CONTROLLER_POSE
- RIGHT_ENGINE_AIM_STABLE
- RIGHT_HAND_WEAPON_OFFSET_STABLE

Observed event counts include FIRE=24, ADS=1, RELOAD=1 with stable weapon/aim binding markers and no recorded bind churn.

The same status file explicitly identifies the renderer model as:
`ONE BF3 CENTER SIMULATION TICK -> CORRECTED UNION COLOR+DEPTH -> GUARDED TWO-EYE OPENXR REPROJECTION`
with `AER=NO` and `NATIVE_DUAL_GEOMETRY_REENTRY=NOT_USED`.

**Classification: SUPPORTED/PROVEN plumbing and interaction integration, NOT native geometry stereo.** V42 proves a working same-tick center-color+depth OpenXR reprojection pipeline with Right Touch/aim integration. It does not prove hidden-surface-correct binocular geometry.

### C3 — v4.3 RESULT recovered and classified
Artifact: `BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip`.

Actual status:
`VERDICT=PARTIAL`.

YES:
- OPENXR_SESSION
- TARGET_SWAPCHAIN
- CENTER_FRAME_PUBLISHED
- RIGHT_CONTROLLER_ACTIONS
- RIGHT_CONTROLLER_POSE
- PROVEN_HEAD_CAMERA
- RIGHT_ENGINE_AIM_STABLE
- RIGHT_VIEWMODEL_POSITION_STABLE

NO:
- CENTER_CAMERA
- SCENE_DEPTH_SELECTED
- VR_VISIBLE
- SAME_TICK_DEPTH_STEREO
- TEMPORAL_COHERENCE
- PROJECTION_CLOSURE

Native log root cause:
`MH_EnableHook Draw idx=13 ... failed=9`, followed by `FATAL D3D11 observer hook installation failed`.

**Classification: INFRASTRUCTURE-FAIL / PARTIAL.** The head/controller/viewmodel path was alive, but the center/depth/render observer failed before the intended visual pipeline could establish itself. Do not use V43 as evidence against V42/V431 depth-reprojection architecture; it is an observer-core regression.

### C4 — v4.3.1 RESULT recovered, then visually falsified as final VR
Artifact: `BF3VR_FULL_VR_V431_RESULT_20260817_011423.zip`.

Actual status reports:
`VERDICT=FULL_VR_PROVEN_HEAD_RIGHT_VIEWMODEL_LIVE`.

YES:
- OPENXR_SESSION
- TARGET_SWAPCHAIN
- CENTER_CAMERA
- SCENE_DEPTH_SELECTED
- CENTER_FRAME_PUBLISHED
- VR_VISIBLE
- SAME_TICK_DEPTH_STEREO
- TEMPORAL_COHERENCE
- PROJECTION_CLOSURE
- RIGHT_CONTROLLER_ACTIONS / POSE
- PROVEN_HEAD_CAMERA
- RIGHT_ENGINE_AIM_STABLE
- RIGHT_VIEWMODEL_POSITION_STABLE

Additional markers:
- HEAD_ANCHOR_MARKERS=2
- HEAD_LOCK_MARKERS=84
- HMD_SANITY_REJECTS=0
- RIGHT_VIEWMODEL_ROTATION_MARKERS=2586
- FIRE=13, ADS=2, RELOAD=1

But V431 still explicitly used the same center-frame reprojection model and `NATIVE_DUAL_GEOMETRY_REENTRY=NOT_USED`.

The subsequently preserved `V431_FAILURE_POSTMORTEM.txt` overrides the optimistic analyzer label for final visual quality:
- submitted XR eye captures showed foreground/disocclusion tearing;
- one center color+depth image cannot reconstruct hidden second-eye geometry;
- the depth-warp renderer was retired for v5;
- v4.3.1 weapon offset write/readback did not prove physical Right Touch weapon placement;
- v5 was designed to switch to absolute controller position and attempt `SoldierWeaponsComponent.weaponTransform` world-transform ownership.

**Classification:**
- PROVEN: V431 observer-core repair and full center/depth/OpenXR/controller/head plumbing were live.
- FALSIFIED as final architecture: single-center-frame depth reprojection is not acceptable normal VR because it cannot recover disoccluded geometry.
- FALSIFIED as physical-hand proof: v4.3.1 offset write/readback is not equivalent to true Touch-space weapon ownership.

### C5 — v5.0 RESULT existence recovered; verdict content still unavailable
Package: `BF3VR_FULL_VR_v5.0_REAL_GEOMETRY_STEREO_RIGHT_HAND_ONECLICK`.
Result inventory: `BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip`.

The preserved corpus confirms the result tree and expected files (`BF3VR_NATIVE.log`, `BF3VR_XR64.log`, `FULLVR_STATUS.txt`, `XR_EYE_CAPTURES`, etc.), but the accessible Library copy currently exposes only the inventory/tree, not the RESULT payload contents.

**Classification: UNKNOWN / RESULT CONTENT RECOVERY PENDING.** Do not infer success from the package name. V50 is now the highest-priority FULL-VR cold-recovery target.

## D. Late v1.24 sequence — still pending detailed classification
Known actual result families include:
- `BF3VR_NATIVE_MVP_RESULT_V124_TRUE_STEREO_SHADOW_SAFE_run_v124_true_stereo_20260817_164231.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_INVVP_CLOSURE_20260817_172925.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_CAUSAL_FORCE_20260817_183956.zip`

Recovered telemetry independently supports working head-hide/6DoF instrumentation, but final true-stereo/INVVP/causal-force verdicts and eye-capture interpretation remain pending.

## E. Reverse-SDK structural candidate map
JetSpeedBF3 lineage remains candidate evidence only, not retail address proof.

RenderViewDesc:
- stereoSeparation `+0x64`
- stereoConvergence `+0x68`

RenderView:
- viewMatrix `+0x200`
- projectionMatrix `+0x2C0`
- viewProjectionMatrix `+0x3C0`
- candidate size `0x480`

Use this only to interpret recovered runtime ownership/provenance.

## F. Recomputed partial decision
The old `Director v2 / AER` line remains historical, not current.

The V42/V431 recovery changes the architecture ranking:
1. **Native Two-Key same-Present scheduler + post-Two-Key eye-output/ABI lineage** remains the strongest primary architecture because it can provide true second-eye geometry.
2. **V50 real-geometry branch** remains a potentially integrated continuation, but its actual result verdict is still UNKNOWN until payload recovery.
3. **V42/V431 center-color+depth reprojection** is retained only as a demonstrated transport/integration fallback; V431 visual evidence falsifies it as final normal VR.
4. **AER frame N/N+1** remains diagnostic only and is not a production candidate.

## CURRENT HARD GATE
**COLD RECOVER V50 + POST-TWO-KEY NATIVE-EYE/ABI + LATE v1.24 RESULT VERDICTS BEFORE ANY NEW LIVE.**

No new LIVE/BAT/DLL/oracle/probe is justified while these exact artifacts remain unread.
