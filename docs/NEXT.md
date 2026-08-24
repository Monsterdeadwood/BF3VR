# BF3VR — NEXT

Updated: 2026-08-25 after a deeper Library/GitHub COLD harvest exposed substantial post-handoff runtime lineage that was absent from the current repo state.

## STATUS
**ACTIVE — COLD RESULT RECOVERY.**

## CURRENT GATE
**RECOVER AND CLASSIFY THE LATEST EXISTING BF3VR RESULTS BEFORE ANY NEW LIVE.**

The previous gate, `NATIVE EYE BOUNDARY PROVENANCE`, is no longer a valid reason to build a new observer. That work already existed and was run.

### Existing post-Two-Key native-eye lineage now recovered from corpus inventory
- `BF3VR_NATIVE_EYE_BOUNDARY_RESULT_20260818_031311`
- `BF3VR_HARDPATCH_SCHEDULER_LOCATOR_v0.1.0`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_034635.zip`
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260818_040514.zip`
- `BF3VR_NATIVE_EYE_PAIR_CAPTURE_v0.3.1_PATCH_WINDOWS_SAFE`
- later ABI closure result `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_133837.zip`

Therefore: **DO NOT build another NATIVE EYE BOUNDARY observer unless these artifacts are recovered and shown to have left a specific unresolved fact.**

### Existing FULL VR lineage also recovered
Actual result trees exist for:
- `BF3VR_FULL_VR_V42_RESULT_20260817_004216.zip`
- `BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip`
- `BF3VR_FULL_VR_V431_RESULT_20260817_011423.zip`
- `BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip`

The v4.2/v4.3/v4.3.1/v5.0 result trees contain combinations of:
- `BF3VR_NATIVE.log`
- `BF3VR_XR64.log`
- `BF3VR_XR64.stderr.log`
- `FULLVR_STATUS.txt`
- `INJECT.log`
- VU logs
- `XR_EYE_CAPTURES`
- source snapshots
- postmortem/support notes.

Package/source lineage includes:
- `BF3VR_FULL_VR_v4.2_VISUAL_GEOMETRY_FIX_ONECLICK`
- `BF3VR_FULL_VR_v4.3_PROVEN_HEAD_RIGHT_VIEWMODEL_ONECLICK`
- `BF3VR_FULL_VR_v4.3.1_OBSERVER_CORE_FIX_ONECLICK`
- `BF3VR_FULL_VR_v5.0_REAL_GEOMETRY_STEREO_RIGHT_HAND_ONECLICK`

Names are NOT proof. The actual result/status/logs must be recovered before promoting claims.

## KNOWN EARLIER FULL VR VERDICT
The earlier v4.0 run at `20260816_235950` is explicitly **PARTIAL** and did not reach the intended runtime path:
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

Do not project this v4.0 verdict onto v4.2/v4.3/v4.3.1/v5.0. Those are later real result runs.

## NEXT 1 — RECOVER LATE RESULT VERDICTS
Highest priority, no game launch:
1. Recover/read `FULLVR_STATUS.txt` from V42, V43, V431 and V50.
2. Recover `V41_VISUAL_FAILURE_ROOT_CAUSE.txt`, `V42_CAMERA_REGRESSION_POSTMORTEM.txt`, `V431_FAILURE_POSTMORTEM.txt`, and `V4_0_1_RESULT_REVIEW_AND_V41_FIX.txt`.
3. Recover the native-eye sequence summaries/logs for boundary, output, pair capture and render-owner ABI closure.
4. Recover any user-visible headset observations tied to those exact result timestamps.
5. Classify every result as PROVEN / SUPPORTED / FALSIFIED / INFRASTRUCTURE-ONLY / PREPARED-UNRUN.

## NEXT 2 — RECOMPUTE THE REAL GATE
After recovery, ask only:
- Did V50 or the later native-eye sequence already identify usable LEFT/RIGHT image-bearing surfaces?
- Did any run already send native same-frame geometry to OpenXR?
- What failed first: native eye ownership, projection, OpenXR transport, camera integration, viewmodel, or controller path?
- Is the Two-Key native scheduler still the strongest primary architecture after the V42-V50 evidence?

Only then choose KEEP / ADAPT / STOP.

## FIVE-LINE PREFLIGHT FOR ANY FUTURE LIVE
**Do not fill this from assumptions. Fill it only after the late-result recovery above.**

MISSING FACT: PENDING late-result recovery.
WHY NOT COLD: currently false — COLD artifacts remain unexhausted.
PASS: not yet defined.
FAIL: not yet defined.
BASELINE MUST HOLD: Two-Key causal native scheduler evidence and all previously proven CameraEntity/OpenXR infrastructure remain preserved.

Because `WHY NOT COLD` is currently false, **no new LIVE/BAT/DLL/oracle/probe is justified yet.**

## PRESERVED STRONG FACT
`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip` remains strong causal evidence:
- Frostbite stereoEnable alone: ~1x render work and no L/R eye switches;
- stereoEnable + forced NvAPI IsActivated: LEFT=4079, RIGHT=4079, opposite same-Present transitions=7750;
- draws/present ~2.00x, clearDS ~2.00x, full RT binds ~1.99x.

This proves a serious native same-Present dual-eye scheduler candidate, but later result lineage must decide how far that path was already integrated.

## REVERSE-SDK CANDIDATE MAP
JetSpeedBF3 lineage confirms useful candidate structure only, not retail addresses:
- RenderViewDesc stereoSeparation `+0x64`
- stereoConvergence `+0x68`
- RenderView viewMatrix `+0x200`
- projectionMatrix `+0x2C0`
- viewProjectionMatrix `+0x3C0`
- RenderView size `0x480`

Use this only to interpret recovered runtime ownership/provenance. Do not transplant old absolute addresses.

## FALLBACK
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d` remains preserved as fallback, not current work.

## DO NOT REPEAT
- another native-eye boundary observer before recovering the existing one;
- another output/pair capture before recovering the existing v0.3.0/v0.3.1 lineage;
- another render-owner ABI probe before recovering v0.2.3/v0.2.4 results;
- AER frame N/N+1 as final stereo;
- broad F-key tuning;
- CameraEntity rediscovery;
- `+0x2A3020` full RenderView hypothesis;
- server-PDB renderer byte transfer;
- View-only matrix surgery;
- broad Total Recon while existing late results remain unread;
- new depth transport while the native path's later results remain unclassified.
