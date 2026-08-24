# BF3VR — EXPERIMENTS / PROVENANCE

Updated: 2026-08-24. A prepared package is not a RESULT. Infrastructure failure is not a scientific FAIL.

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

Recorded next:
`Capture exact caller chains and render-target identities at EYE_BOUNDARY, then bind those two native eye outputs to the existing x86->x64 OpenXR transport.`

A post-run PowerShell collection command had a quoting/escaping error around `SilentlyContinue^`, but the three-phase causal test and summary completed before that collector warning. Do not downgrade the runtime verdict because of the packaging warning.

## 2026-08-17 — FULL AUTOPSY v1.1.5 HARD RESUME
**Static run:** `C:\GOG Games\Far Cry 2\BF3VR_BLOODHOUND_LAB_v1.0\RESULTS\RUN_FULL_AUTOPSY_V11_TURBO_20260817_053402`
**Class:** STATIC CORPUS REUSE SUCCESS / RUNTIME INJECTION FAILURE.

Recovered exact static assets included Open Beta client bf3.exe, server PDB and client IDB. The existing runtime tracer build cache was reused, VeniceEXT server module loaded, dedicated server initialized and graphical client PID 24808 was found.

Runtime tracer injection then failed repeatedly in `Inject-Early.ps1` with `IndexOutOfRangeException`; all attempts failed and original server/project state was restored.

Meaning: this run does **not** falsify renderer hypotheses. It only falsifies that particular injector/orchestration implementation.

The broader corpus records later FULL AUTOPSY result archives through `BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260818_033428.zip`; these remain COLD evidence to mine before any new observer is built.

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

`ordinal 6 / NEAREST_PRE_CS` reached main + CS + PS + VS eye state and `FIRST_FULL_COHERENT_EYE_READY`; shadows improved.

## `+0x2A3020` render reentry
**Class:** FALSIFIED.

Incomplete stretched/subpass-like output rather than full second world render.

## Right-controller aim proof v1.0.1
**Class:** PARTIAL / DOWNSTREAM.

Quest RIGHT pose -> x64 helper -> UDP 32182 -> VeniceEXT external aim candidate path. No final ballistics/visible weapon proof.

## NVAPI STEREO BOOT GATE v1.0 / v1.1.0
**Class:** HISTORICAL PARTIAL GATE EVIDENCE.

Startup query/post-start toggle work alone did not activate the native scheduler. The later Two-Key result resolves the missing condition: Frostbite runtime stereo enablement and activated NV gate must be combined in the tested runtime.

## Beta/PDB archaeology
**Tools:** `BF3VR_PDB_ORACLE`, `JUL13 XREF ORACLE`, `REFLECTION ORACLE v2.0.1`.
**Class:** STATIC CANDIDATE GENERATOR.

~12,851 FieldInfo candidates, ~1,313 validated classes and ~7,262 fields. Server PDB is architecture vocabulary, not retail renderer byte authority.

## Porous / Total Recon / Bloodhound / Observatory
**Class:** CORPUS / FROZEN BROAD INFRASTRUCTURE.

Reuse narrow artifacts and static proof only. Do not restart a broad scan while the exact eye-boundary question is available.

## v2.2 -> v2.3.4 depth transport
**Class:** PRESERVED FALLBACK LINE.

v2.2 direct tested R24G8_TYPELESS share failed E_INVALIDARG. v2.3.x prepared private typeless -> typed carrier -> XR64 transport. Exact v2.3.4 package exists and remains unpromoted as primary because the later native Two-Key result provides a stronger same-Present route.
