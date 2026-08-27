# BF3VR — EXPERIMENTS / PROVENANCE

Updated: 2026-08-27. A prepared package is not a RESULT. Infrastructure failure is not a scientific FAIL. A green analyzer verdict is not allowed to override saved binocular output.

## 2026-08-18 — TWO-KEY NATIVE STEREO ORACLE v0.1.0
**Artifact:** `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`  
**Class:** STRONG CAUSAL NATIVE-SCHEDULER RESULT.

Single objective: does hidden Frostbite stereo wake when BOTH runtime gates are opened?

Phases:
- A CONTROL: `stereoEnable=false`, NvAPI `IsActivated` not forced.
- B ENGINE: `stereoEnable=true`, NvAPI not forced.
- C FULL: `stereoEnable=true`, fake-handle NvAPI `IsActivated=true` forced.

No OpenXR, no CameraEntity, no AER, no matrix patch.

Execution facts:
- fresh x86 oracle + injector verified;
- VU client build 20939 launched;
- VeniceEXT 1.16.0 client mod loaded;
- runtime stereo settings made writable;
- A/B/C phases completed automatically;
- settings restored PASS.

Causal measurements:
- B L/R eye switches: 0/0; render work ~1x control.
- C L/R eye states: 4079/4079.
- C opposite-eye same-Present transitions: 7750.
- C forced IsActivated samples: 408.
- C draws/present ~2.00x control.
- C clearDS/present ~2.00x control.
- C fullRT/present ~1.99x control.

Recorded verdict:
`TWO_KEY_NATIVE_SAMEFRAME_DUAL_EYE_STRONG_CANDIDATE`.

Meaning: a native same-Present dual-eye scheduler is causally present when both gates are open. Exact eye image resources/output ownership remain a separate proof.

A post-run PowerShell collection command had a quoting/escaping warning after the causal test completed. It does not downgrade the runtime verdict.

## 2026-08-18 — POST-TWO-KEY NATIVE EYE / OUTPUT / ABI SEQUENCE
**Class:** EXECUTED RESULT LINEAGE / DETAILED VERDICTS STILL COLD-PENDING.

Known artifacts:
- `BF3VR_NATIVE_EYE_BOUNDARY_RESULT_20260818_031311`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_034635.zip`
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260818_040514.zip`
- `BF3VR_NATIVE_EYE_PAIR_CAPTURE_v0.3.1_PATCH_WINDOWS_SAFE`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_133837.zip`

The output-capture inventory contains `EYE_OUTPUT_NATIVE.log`, `SUMMARY_FIRST.txt`, scheduler source, VEXT logs, build/injection evidence and eye-capture storage.

**STOP RULE:** no equivalent new native-eye/output/pair/ABI experiment until these exact result contents are recovered.

## 2026-08-17 — FULL VR v4.2
**Artifact:** `BF3VR_FULL_VR_V42_RESULT_20260817_004216.zip`  
**Recorded verdict:** `FULL_VR_LIVE_STABLE_RIGHT_HAND`  
**Class:** LIVE INTEGRATION SUCCESS / DEPTH-REPROJECTION, NOT NATIVE GEOMETRY.

YES fields included OpenXR session, target swapchain, center camera, scene depth, center-frame publication, visible VR, same-tick depth stereo, temporal/projection closure, Right Touch actions/pose, engine aim and stable weapon-offset readback.

Event harvest included FIRE=24, ADS=1, RELOAD=1.

Architecture recorded by the RESULT itself:
`ONE BF3 CENTER SIMULATION TICK -> CORRECTED UNION COLOR+DEPTH -> GUARDED TWO-EYE OPENXR REPROJECTION`
with `AER=NO` and `NATIVE_DUAL_GEOMETRY_REENTRY=NOT_USED`.

Meaning: proves a working center-color+depth OpenXR/controller integration pipeline, not true second-eye hidden geometry.

## 2026-08-17 — FULL VR v4.3
**Artifact:** `BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip`  
**Recorded verdict:** `PARTIAL`  
**Class:** INFRASTRUCTURE FAILURE / NOT A RENDERER-NEGATIVE RESULT.

Alive:
- OpenXR session and target swapchain;
- Right Touch pose/actions;
- proven head-camera path;
- engine aim and viewmodel telemetry.

Not established:
- center camera/depth;
- visible VR;
- same-tick depth stereo;
- temporal/projection closure.

Native root cause:
`MH_EnableHook Draw idx=13 ... failed=9`
then
`FATAL D3D11 observer hook installation failed`.

Meaning: observer-core regression. Do not treat as architecture falsification.

## 2026-08-17 — FULL VR v4.3.1
**Artifact:** `BF3VR_FULL_VR_V431_RESULT_20260817_011423.zip`  
**Recorded analyzer verdict:** `FULL_VR_PROVEN_HEAD_RIGHT_VIEWMODEL_LIVE`  
**Class:** PLUMBING SUCCESS + FINAL-ARCHITECTURE VISUAL FAIL.

Live fields included OpenXR, target swapchain, center camera/depth, center-frame publication, visible VR, same-tick reprojection, temporal/projection closure, Right Touch, head camera, engine aim and viewmodel telemetry.

Notable telemetry:
- HEAD_LOCK_MARKERS=84
- HMD_SANITY_REJECTS=0
- RIGHT_VIEWMODEL_ROTATION_MARKERS=2586
- FIRE=13, ADS=2, RELOAD=1

But the renderer remained single-center-frame color+depth reprojection and explicitly did not use native dual-geometry reentry.

Preserved `V431_FAILURE_POSTMORTEM.txt` records the real visual result:
- XR eye captures show foreground/disocclusion tearing;
- one center color+depth image cannot reconstruct hidden second-eye geometry;
- depth warp retired for v5;
- weapon offset write/readback does not prove physical Right Touch placement.

Meaning:
- observer/plumbing integration: PROVEN;
- center-frame depth warp as final normal VR: FALSIFIED;
- v4.3.1 offset path as physical Touch weapon ownership: FALSIFIED.

## 2026-08-17 — FULL VR v5.0
**Result inventory:** `BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip`  
**Package:** `BF3VR_FULL_VR_v5.0_REAL_GEOMETRY_STEREO_RIGHT_HAND_ONECLICK`  
**Class:** ACTUAL RESULT EXISTS / VERDICT UNKNOWN.

Corpus inventory confirms a result tree with native/XR logs, `FULLVR_STATUS.txt`, VU logs, source snapshot and `XR_EYE_CAPTURES`.

The currently accessible Library copy does not expose the RESULT payload itself.

Meaning: do not promote `REAL_GEOMETRY_STEREO_RIGHT_HAND` from the package name. V50 payload recovery is a current COLD gate.

## 2026-08-17 — late v1.24 true-stereo / INVVP / causal-force families
**Class:** EXECUTED RESULT LINEAGE / FINAL VERDICTS PENDING COLD RECOVERY.

Known results:
- `BF3VR_NATIVE_MVP_RESULT_V124_TRUE_STEREO_SHADOW_SAFE_run_v124_true_stereo_20260817_164231.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_INVVP_CLOSURE_20260817_172925.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_CAUSAL_FORCE_20260817_183956.zip`

Telemetry confirms active head/body/visibility instrumentation; final eye-capture interpretation must be recovered before promoting stereo claims.

## 2026-08-17 — FULL AUTOPSY v1.1.5 HARD RESUME
**Static run:** `C:\GOG Games\Far Cry 2\BF3VR_BLOODHOUND_LAB_v1.0\RESULTS\RUN_FULL_AUTOPSY_V11_TURBO_20260817_053402`  
**Class:** STATIC CORPUS REUSE SUCCESS / RUNTIME INJECTION FAILURE.

Recovered exact static assets included Open Beta client bf3.exe, server PDB and client IDB. Existing runtime tracer build cache was reused, VeniceEXT server module loaded, dedicated server initialized and graphical client PID 24808 was found.

Runtime tracer injection failed repeatedly in `Inject-Early.ps1` with `IndexOutOfRangeException`; all attempts failed and original state was restored.

Meaning: does not falsify renderer hypotheses; only that injector/orchestration implementation.

## Camera Probe EXP01 — 2026-08-13
**Artifact:** `BF3VR_VU_EXP01_KEYED_RESULT_20260813_035946.zip`  
**Class:** PROVEN engine-camera control baseline.

VeniceEXT CameraEntity stages exercised world/local translation, yaw/pitch/roll and FOV. CameraEntity/LinearTransform is an actual control surface.

## v1.8 / v1.9 GPU/OpenXR bridge
**Class:** PROVEN infrastructure.

Established world-locked OpenXR display and x86 D3D11 -> x64 GPU transport with shared GPU texture/keyed synchronization.

## v1.10 CAMERA / PROJECTION DISCOVERY
**Class:** PASSIVE discovery.

Read-only D3D11 observation led to the main 0x160 camera packet and downstream families.

## v1.12.x CameraEntity HMD Center
**Class:** PROVEN camera/body control.

Camera follows the soldier while HMD yaw/pitch/roll/XYZ controls actual BF3 camera independently.

## v1.12.4 self-body
**Class:** PROVEN narrow result.

Head bone 45 can be hidden.

## v1.12.5 FirstPersonTransform oracle
**Class:** NEGATIVE / DISPROVEN as visible weapon owner.

Large synthetic changes reached the hook but did not move the visible weapon/viewmodel as predicted.

## v1.15 two-eye OpenXR family
**Class:** PROVEN transport/projection capability.

True two-eye `XrCompositionLayerProjection` path exists.

## AER alternating-eye renderer
**Class:** CAPABILITY PROOF + FINAL-PATH FALSIFICATION.

Distinct eye geometry and depth/parallax reached OpenXR, but eyes belonged to different game/tracking moments. Preserved example LEFT poseSeq=3998 vs RIGHT poseSeq=4246.

## v1.20 stereo coherence family
**Artifact:** `BF3VR_NATIVE_MVP_RESULT_v1_20_STEREO_COHERENCE_20260814_235058.zip`  
**Class:** INCOMPLETE / NOT FINAL.

Historical logs include repeated incoherent markers.

## v1.23 / v1.24 PAIR-POSE LATCH
**Class:** IMPORTANT scheduling evidence, not final solution.

v1.24 latched one tracking sample across LEFT+RIGHT and rejected mixed-pose pairs but did not become accepted final renderer.

## v1.22 downstream coherent-eye family
**Class:** STRONG causal evidence.

`ordinal 6 / NEAREST_PRE_CS` reached main + CS + PS + VS eye mutation and `FIRST_FULL_COHERENT_EYE_READY`; shadows improved.

## `+0x2A3020` render reentry
**Class:** FALSIFIED.

Incomplete stretched/subpass-like output rather than full second world render.

## Right-controller aim proof v1.0.1
**Class:** PARTIAL / DOWNSTREAM.

Quest RIGHT pose -> x64 helper -> UDP 32182 -> VeniceEXT external aim candidate path. V42/V431 later prove stable action/pose/engine-aim plumbing, but not physical visible weapon ownership.

## NVAPI STEREO BOOT GATE v1.0 / v1.1.0
**Class:** HISTORICAL PARTIAL GATE EVIDENCE.

Startup query/post-start toggle work alone did not activate the native scheduler. The later Two-Key result resolves the missing condition: Frostbite runtime stereo enablement and activated NV gate must be combined in the tested runtime.

## Beta/PDB archaeology
**Tools:** `BF3VR_PDB_ORACLE`, `JUL13 XREF ORACLE`, `REFLECTION ORACLE v2.0.1`  
**Class:** STATIC CANDIDATE GENERATOR.

~12,851 FieldInfo candidates, ~1,313 validated classes and ~7,262 fields. Server PDB is architecture vocabulary, not retail renderer byte authority.

## Porous / Total Recon / Bloodhound / Observatory
**Class:** CORPUS / FROZEN BROAD INFRASTRUCTURE.

Reuse narrow artifacts and static proof only. Do not restart a broad scan while exact late RESULT payloads remain unread.

## v2.2 -> v2.3.4 depth transport
**Class:** PRESERVED FALLBACK LINE.

v2.2 direct tested R24G8_TYPELESS share failed E_INVALIDARG. v2.3.x prepared private typeless -> typed carrier -> XR64 transport. Exact v2.3.4 package exists.

The later Two-Key native scheduler is primary. V431 further proves that one-center-frame depth reprojection cannot be the final normal-VR architecture because disoccluded geometry is fundamentally missing.
