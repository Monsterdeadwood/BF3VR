# BF3VR — RESULT INDEX

Project status: **ACTIVE — COLD RESULT RECOVERY**. Updated 2026-08-27 after direct classification of FULL-VR V42/V43/V431 and reconciliation with the Aug-18 native Two-Key line.

## PRIMARY CURRENT CAUSAL RESULT — 2026-08-18
### `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`
**Class:** PROVEN NATIVE SAME-PRESENT SCHEDULER CONDITION / STRONG DUAL-EYE CANDIDATE.

Three phases isolated the two gates:
- A: engine stereo OFF, NV activation not forced.
- B: engine stereo ON, NV activation not forced.
- C: engine stereo ON, NV activation forced ON.

B stayed effectively mono: no L/R eye switches and ~1x control render work.

C produced:
- L/R eye states `4079/4079`;
- opposite-eye same-Present transitions `7750`;
- ~2x draws/present;
- ~2x depth clears/present;
- ~1.99x full-size RT binds/present.

Recorded verdict: `TWO_KEY_NATIVE_SAMEFRAME_DUAL_EYE_STRONG_CANDIDATE`.

Current interpretation: native same-Present eye scheduling is causally proven; exact image-bearing L/R resource ownership is still a separate result-recovery question.

## POST-TWO-KEY EXISTING RESULT SEQUENCE — 2026-08-18
**Class:** EXECUTED / CONTENT RECOVERY PENDING.

Known artifacts:
- `BF3VR_NATIVE_EYE_BOUNDARY_RESULT_20260818_031311`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_034635.zip`
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260818_040514.zip`
- `BF3VR_NATIVE_EYE_PAIR_CAPTURE_v0.3.1_PATCH_WINDOWS_SAFE`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_133837.zip`

Confirmed output-capture tree content:
- `EYE_OUTPUT_NATIVE.log`
- `SUMMARY_FIRST.txt`
- `scheduler_oracle.cpp`
- VEXT logs
- injection/build logs
- eye-capture path.

These results must be read before any equivalent new native-eye/output/ABI observer is justified.

## FULL-VR INTEGRATED RESULT LINEAGE — 2026-08-17

### `BF3VR_FULL_VR_V42_RESULT_20260817_004216.zip`
**Class:** WORKING INTEGRATION / CENTER COLOR+DEPTH REPROJECTION, NOT NATIVE GEOMETRY.

Recorded verdict: `FULL_VR_LIVE_STABLE_RIGHT_HAND`.

YES: OpenXR, target swapchain, center camera/depth, center frame, visible VR, same-tick depth stereo, temporal/projection closure, Right Touch actions/pose, engine aim, stable weapon offset readback.

Recorded renderer model: one center simulation tick -> corrected color+depth -> guarded two-eye OpenXR reprojection; native dual-geometry reentry not used.

### `BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip`
**Class:** PARTIAL / OBSERVER-CORE INFRASTRUCTURE FAILURE.

OpenXR, target swapchain, controller/head/aim/viewmodel telemetry were alive. Center/depth/visual/stereo closure failed because D3D11 Draw observer hook enable returned `failed=9` and observer installation aborted.

This is not a renderer architecture falsification.

### `BF3VR_FULL_VR_V431_RESULT_20260817_011423.zip`
**Class:** PLUMBING SUCCESS + VISUAL ARCHITECTURE FAIL.

Analyzer status reported all major center/depth/OpenXR/controller/head paths live. But the actual architecture remained one-center-frame depth reprojection.

`V431_FAILURE_POSTMORTEM.txt` records foreground/disocclusion tearing in XR eye captures and states that one center color+depth image cannot reconstruct hidden second-eye geometry.

Accepted classification:
- integration/plumbing: PROVEN;
- depth warp as final normal VR: FALSIFIED;
- weapon-offset write/readback as physical Right Touch placement: FALSIFIED.

### `BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip`
**Class:** ACTUAL RESULT EXISTS / VERDICT UNKNOWN.

Corpus inventory confirms a result tree with `BF3VR_NATIVE.log`, `BF3VR_XR64.log`, `FULLVR_STATUS.txt`, VU logs, source snapshot and `XR_EYE_CAPTURES`.

The accessible Library copy does not currently expose the V50 result payload. Do not infer success from the package name `REAL_GEOMETRY_STEREO_RIGHT_HAND`.

## LATE v1.24 RESULT FAMILIES — 2026-08-17
**Class:** EXECUTED / FINAL VERDICTS AND EYE-CAPTURE INTERPRETATION PENDING.

Known artifacts:
- `BF3VR_NATIVE_MVP_RESULT_V124_TRUE_STEREO_SHADOW_SAFE_run_v124_true_stereo_20260817_164231.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_INVVP_CLOSURE_20260817_172925.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_CAUSAL_FORCE_20260817_183956.zip`

The causal-force archive is large and preserves extensive XR eye captures. Mine these before creating new projection/deferred/shadow experiments.

## 2026-08-18 / 2026-08-17 — Bloodhound result family
Preserved corpus records include:
- `BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260818_033428.zip`
- `BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260817_195110.zip`
- `...171519.zip`
- `...162841.zip`
- `...154628.zip`
- `...055341.zip`
- `BF3VR_BLOODHOUND_NATIVE_STEREO_GATE_RESULT_20260816_170357.zip`
- V02/V03/V04/V051/V052/V061 native-stereo gate result families
- `BF3VR_BLOODHOUND_RENDERVIEW_DEPTH_ORACLE_V102_RESULT_20260816_203648.zip`
- `BF3VR_BLOODHOUND_RENDERVIEW_DEPTH_ORACLE_V110_RESULT_20260816_205303.zip`

Artifact names alone are not scientific verdicts.

## 2026-08-17 — FULL AUTOPSY v1.1.5 HARD RESUME
**Static run:** `RUN_FULL_AUTOPSY_V11_TURBO_20260817_053402`  
**Class:** STATIC CORPUS REUSE SUCCESS / RUNTIME INJECTOR FAILURE.

The run located exact beta/PDB/IDB assets, reused a build, loaded the VeniceEXT module, initialized the server and found graphical VU client PID 24808. Injection then failed in `Inject-Early.ps1` with `IndexOutOfRangeException`. Original state was restored.

No renderer hypothesis should be marked FAIL from this infrastructure run.

## Reverse-SDK RenderView layout evidence
JetSpeedBF3 lineage preserves relative candidates:
- `RenderViewDesc +0x64 stereoSeparation`, `+0x68 stereoConvergence`;
- RenderView matrices `+0x200..+0x440`;
- candidate size `0x480`;
- GameRenderViewParams current/previous views at `+0x000/+0x480`.

Class: **SOURCE/LINEAGE CANDIDATE**, not retail runtime proof.

## Primary deep archive — 2026-08-16
`BF3VR_MASTER_HANDOFF_FULL_20260816.md`  
SHA256 `8F70FD7389BFB86169308AC2ADBCFA769218D47714497F83845DB1D9BCF90D85`  
20,979,007 bytes / 335,611 lines.

Authority for pre-Aug-17 history only. Later exact RESULT evidence supersedes its old current-gate conclusion.

## Historical proven/negative result families
- `BF3VR_VU_EXP01_KEYED_RESULT_20260813_035946.zip` — PROVEN CameraEntity control.
- v1.8/v1.9 — PROVEN x86 D3D11 -> x64/OpenXR transport.
- v1.10 — PASSIVE camera/projection discovery.
- v1.12.2/v1.12.3 — PROVEN CameraEntity HMD/body 6DoF.
- v1.12.4 — PROVEN head bone45 hide.
- v1.12.5 — NEGATIVE as visible weapon owner.
- v1.15 — PROVEN two-eye OpenXR projection infrastructure.
- AER — distinct eye geometry capability, FALSIFIED as final adjacent-frame renderer.
- v1.22 — strong downstream main+CS+PS+VS coherent-eye evidence.
- `+0x2A3020` — FALSIFIED as full RenderView/world reentry.
- external controller aim family — partial/downstream; later V42/V431 prove stable controller/aim plumbing but not physical weapon ownership.
- beta/PDB archaeology — STATIC CANDIDATE GENERATOR.

## Preserved depth fallback
Exact package:
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d`.

Class: **FALLBACK ONLY.** V431 establishes that a one-center-frame depth renderer cannot be final normal VR because disoccluded geometry is missing.

## CURRENT RESULT-RECOVERY ORDER
1. V50 actual RESULT payload.
2. post-Two-Key native eye boundary/output/pair/ABI summaries and logs.
3. late v1.24 true-stereo/INVVP/causal-force verdicts and captures.
4. exact user headset observations tied to those runs.

No new LIVE until this existing evidence is cold-closed.
