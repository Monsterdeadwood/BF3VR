# BF3VR — STATE SYNC

Snapshot reconciled: **2026-08-27**.

This file is the cross-branch synchronization checkpoint. It supersedes the older 2026-08-24 frozen/v2.3.4 resume state.

## SOURCES RECONCILED
- GitHub canonical state through the Aug 25 late-result recovery commits.
- `BF3VR_MASTER_HANDOFF_FULL_20260816.md` for pre-Aug-17 history.
- actual Library RESULT artifacts for FULL-VR V42, V43 and V431.
- preserved `V431_FAILURE_POSTMORTEM.txt` from the v5 package lineage.
- corpus inventories proving existence of V50 and post-Two-Key native-eye/ABI result trees.
- preserved Two-Key native-stereo causal result.

Historical giant handoffs remain evidence archives; they do not override later exact RESULT content.

## PROJECT STATUS
**ACTIVE — COLD RESULT RECOVERY.**

The project is no longer classified as frozen/stopped.

No new intrusive LIVE is currently justified because later existing artifacts remain unread.

## STRONGEST CURRENT RENDERER FACT
`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`.

With Frostbite stereo enabled but no forced NvAPI activation:
- L/R switches = 0/0;
- render work stayed ~1x control.

With Frostbite stereo enabled AND NvAPI `IsActivated=true` forced:
- LEFT=4079;
- RIGHT=4079;
- opposite-eye same-Present transitions=7750;
- draws/depth-clears/full-size RT work ~2x control.

**PROVEN:** native same-Present dual-eye scheduling exists in the tested BF3/VU runtime when both gates are open.

## FULL-VR RESULT RECOVERY NOW CLOSED THROUGH V431

### V42
Artifact: `BF3VR_FULL_VR_V42_RESULT_20260817_004216.zip`.

Classification: working same-tick center-color+depth OpenXR reprojection + camera/controller/aim integration. NOT native dual geometry.

### V43
Artifact: `BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip`.

Classification: PARTIAL due D3D11 observer Draw-hook enable failure (`MH_EnableHook ... failed=9`). Not a renderer-negative result.

### V431
Artifact: `BF3VR_FULL_VR_V431_RESULT_20260817_011423.zip`.

Classification:
- observer/core and center/depth/OpenXR/controller/head plumbing live: PROVEN;
- one-center-frame depth reprojection as final normal VR: FALSIFIED by saved eye captures/postmortem due foreground/disocclusion tearing;
- weapon-offset write/readback as physical Right Touch placement: FALSIFIED.

### V50
`BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip` exists and its tree is inventoried, but accessible evidence currently does not expose the actual payload content.

Classification: **UNKNOWN — COLD PAYLOAD RECOVERY REQUIRED.**

Do not infer success from the package name.

## POST-TWO-KEY NATIVE-EYE LINE EXISTS
Existing artifacts include:
- native eye boundary result;
- hardpatch scheduler locator;
- render-owner ABI closure results;
- native eye output capture;
- native eye pair-capture lineage.

The output-capture inventory explicitly contains `EYE_OUTPUT_NATIVE.log`, `SUMMARY_FIRST.txt`, scheduler source, VEXT logs and build/injection evidence.

Therefore equivalent new probes are duplicate research until these results are read.

## LATE v1.24 LINE EXISTS
Preserved actual results include true-stereo/shadow-safe, INVVP closure and causal-force families. Their final visual/capture verdicts remain to be normalized.

## PROVEN FOUNDATION
- CameraEntityData/TakeControl controls actual engine camera.
- body-follow + HMD 6DoF reached BF3 camera.
- head bone 45 hide works.
- x86 D3D11 -> x64 -> OpenXR GPU color transport works.
- true two-eye OpenXR projection path exists.
- main camera CB is 0x160 / 352 bytes with correlated View/Projection/VP/rotation-only-VP/camera-position layout.
- downstream PS/VS/CS inverse-VP families exist and affect deferred/shadow coherence.
- AER can render/transport geometrically distinct eye images, but not coherently across adjacent game frames.
- Two-Key native same-Present scheduler is causally proven.
- V42/V431 prove center-frame+depth OpenXR/control plumbing can run end-to-end.

## FALSIFIED / CLOSED
- adjacent-frame AER as final renderer;
- one-center-frame depth reprojection as final normal VR;
- V431 weapon-offset readback as physical Touch-owned weapon placement;
- `+0x2A3020` as full RenderView reentry;
- View-only camera surgery as coherent final eye patch;
- `Client:UpdateFirstPersonTransform` as proven visible weapon owner;
- dedicated-server PDB renderer byte transfer to retail;
- direct tested R24G8_TYPELESS shared-depth creation path;
- post-start NVAPI toggle by itself as sufficient scheduler control;
- broad F-key tuning as resume strategy;
- TOTAL RECON as primary active path;
- blocking client launch on server-log/Zeus readiness;
- rebuilding native-eye/output/ABI probes before reading the existing results.

## CURRENT ARCHITECTURE ORDER
1. **Two-Key native same-Present scheduler + existing post-Two-Key native-eye/output/ABI continuation.**
2. **V50 integrated real-geometry branch**, verdict pending actual result recovery.
3. **V42/V431 depth reprojection**, fallback/integration donor only.
4. **AER adjacent-frame**, diagnostic only.

## CONCRETE TARGETS RETAINED
Main camera packet historical runtime labels:
- Map `+0x2A2143`
- Unmap `+0x2A2240`
- size 0x160
- `+0x30` View
- `+0x70` Projection
- `+0xB0` Projection*View
- `+0xF0` rotation-only VP / sky family
- `+0x140` camera world position

Downstream PS/VS:
- Map `+0x2AC936`
- PS Unmap `+0x2AC1ED`
- VS Unmap `+0x2AC197`
- size 12800
- matrix `+0x130`

Downstream CS:
- Map `+0x2AE8EE`
- Unmap `+0x2AE96D`
- size 65536
- matrix `+0x000`

Dead reentry:
- `+0x2A3020`

Aim/FP candidates:
- AimDir `+0x0060`
- UseExternalAimDir `+0x01D4`
- AuthoritativeEyePosition `+0x007C`
- DisableAiming `+0x007D`
- FirstPersonCameraData.Offset `+0x0010`
- FirstPersonCameraData.Rotation `+0x0040`

Caution: `+0x2A...` remain historical runtime labels. Re-establish exact module identity before reuse.

## CURRENT GATE
**COLD RECOVER V50 + POST-TWO-KEY NATIVE-EYE/OUTPUT/ABI + LATE v1.24 VERDICTS/CAPTURES.**

Only then define a single remaining primary fact and decide whether a LIVE experiment is necessary.

## CROSS-BRANCH RULE
On every resume: STATE SYNC first; newer exact RESULT evidence outranks old handoff conclusions; never silently promote package names; serialize intrusive mutations; preserve Two-Key and CameraEntity/OpenXR baselines.
