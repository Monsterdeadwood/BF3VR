# BF3VR — LATE RESULT RECOVERY MAP — 2026-08-25

Purpose: preserve what was newly rediscovered from Library/corpus inventory before any new runtime work.

## Why this file exists
The canonical repo had been reconstructed from `BF3VR_MASTER_HANDOFF_FULL_20260816.md`, then advanced with the Aug 18 Two-Key native stereo result. A deeper Library COLD harvest exposed substantial additional Aug 17-18 result lineage that had not yet been normalized into GitHub.

This file records **existence/provenance only** where verdict content has not yet been recovered. A package/result name is not scientific proof.

## A. Two-Key causal anchor — verdict recovered
Artifact:
`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`

Recovered verdict:
`TWO_KEY_NATIVE_SAMEFRAME_DUAL_EYE_STRONG_CANDIDATE`

Phase C with Frostbite `stereoEnable=true` plus forced NvAPI `IsActivated=true` produced:
- LEFT eye selections: 4079
- RIGHT eye selections: 4079
- opposite-eye same-Present transitions: 7750
- draws/present ~2.00x control
- depth clears/present ~2.00x control
- full RT binds/present ~1.99x control

This remains strong causal evidence for a native same-Present dual-eye scheduler candidate.

## B. Post-Two-Key native-eye sequence — artifacts exist, verdict recovery pending
Recovered from corpus inventory:

### B1 — Native eye boundary
`BF3VR_NATIVE_EYE_BOUNDARY_RESULT_20260818_031311`

Associated tooling/result lineage includes early render-owner ABI material.

### B2 — Hardpatch scheduler locator
`BF3VR_HARDPATCH_SCHEDULER_LOCATOR_v0.1.0`

### B3 — Render-owner ABI closure
Known result artifacts:
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_034635.zip`
- later `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_133837.zip`

Package lineage reached at least v0.2.4.

### B4 — Native eye output capture
`BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260818_040514.zip`

Result tree included:
- `EYE_OUTPUT_NATIVE.log`
- `SUMMARY_FIRST.txt`
- `scheduler_oracle.cpp`
- VEXT logs
- injection/build logs
- capture path information.

### B5 — Native eye pair capture
`BF3VR_NATIVE_EYE_PAIR_CAPTURE_v0.3.1_PATCH_WINDOWS_SAFE`

This package was created after the output-capture stage and therefore must be recovered before inventing another L/R pair observer.

## C. FULL VR v4.x/v5.0 sequence — actual result runs exist
### C1 — v4.0 known negative infrastructure result
Observed run: `20260816_235950`.

Verdict: `PARTIAL`.

Explicit NO fields included:
- OPENXR_SESSION
- TARGET_SWAPCHAIN
- CENTER_CAMERA
- SCENE_DEPTH_SELECTED
- CENTER_FRAME_PUBLISHED
- VR_VISIBLE
- SAME_TICK_DEPTH_STEREO
- TEMPORAL_COHERENCE
- RIGHT_CONTROLLER_ACTIONS
- RIGHT_CONTROLLER_POSE
- RIGHT_HAND_WEAPON_OFFSET_BOUND
- RIGHT_ENGINE_AIM_BOUND

This does not determine later v4.2-v5.0 verdicts.

### C2 — v4.2 actual result exists
Package:
`BF3VR_FULL_VR_v4.2_VISUAL_GEOMETRY_FIX_ONECLICK`

Result:
`BF3VR_FULL_VR_V42_RESULT_20260817_004216.zip`

Result tree contains native/XR logs, `FULLVR_STATUS.txt`, VU logs and `XR_EYE_CAPTURES`.

Verdict: **NOT YET RECOVERED**.

### C3 — v4.3 actual result exists
Package:
`BF3VR_FULL_VR_v4.3_PROVEN_HEAD_RIGHT_VIEWMODEL_ONECLICK`

Result:
`BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip`

Supporting notes present in lineage include:
- `V41_VISUAL_FAILURE_ROOT_CAUSE.txt`
- `V42_CAMERA_REGRESSION_POSTMORTEM.txt`
- `V4_0_1_RESULT_REVIEW_AND_V41_FIX.txt`

Verdict: **NOT YET RECOVERED**. Do not infer success from the word `PROVEN` in the package name.

### C4 — v4.3.1 actual result exists
Package:
`BF3VR_FULL_VR_v4.3.1_OBSERVER_CORE_FIX_ONECLICK`

Result:
`BF3VR_FULL_VR_V431_RESULT_20260817_011423.zip`

Lineage includes `README_V431_RED_BLUE_FIX_RU.txt` plus Ghidra/closure material.

Verdict: **NOT YET RECOVERED**.

### C5 — v5.0 actual result exists
Package:
`BF3VR_FULL_VR_v5.0_REAL_GEOMETRY_STEREO_RIGHT_HAND_ONECLICK`

Result:
`BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip`

The result tree contains:
- `BF3VR_NATIVE.log`
- `BF3VR_XR64.log`
- `BF3VR_XR64.stderr.log`
- `FULLVR_STATUS.txt`
- `INJECT.log`
- VU logs
- `XR_EYE_CAPTURES`
- source snapshot

The v5 source lineage also contains `V431_FAILURE_POSTMORTEM.txt` and right-controller/OpenXR code.

Verdict: **NOT YET RECOVERED**. Do not promote `REAL_GEOMETRY_STEREO_RIGHT_HAND` from a package name alone.

## D. Reverse-SDK structural candidate map
Public JetSpeedBF3 reverse SDK supports the following historical layout as lineage evidence:

RenderViewDesc:
- transform +0x00
- fovY +0x48
- near/far +0x50/+0x54
- aspect +0x58
- stereoSeparation +0x64
- stereoConvergence +0x68
- viewportOffset +0x6C
- viewportScale +0x74

RenderView:
- descriptor +0x000
- dirtyFlags +0x080
- fovX +0x1F0
- viewMatrix +0x200
- viewMatrixTranspose +0x240
- viewMatrixInverse +0x280
- projectionMatrix +0x2C0
- viewMatrixAtOrigin +0x300
- projectionMatrixTranspose +0x340
- projectionMatrixInverse +0x380
- viewProjectionMatrix +0x3C0
- viewProjectionMatrixTranspose +0x400
- viewProjectionMatrixInverse +0x440
- size ~0x480

This is useful to interpret runtime results. Old SDK absolute addresses must not be transplanted into retail/VU.

## E. Current decision
**ADAPT PATH.**

Previous proposed new `NATIVE EYE BOUNDARY PROVENANCE OBSERVER` is stopped because equivalent/later experiments already exist.

Current hard gate:
**RECOVER LATE RESULT VERDICTS AND USER-VISIBLE OUTCOMES.**

Only after v4.2/v4.3/v4.3.1/v5.0 plus boundary/output/pair/ABI results are classified may a new LIVE be justified.
