# BF3VR — EXPERIMENTS / PROVENANCE

Updated: 2026-08-24. A prepared package is not a RESULT. Infrastructure failure is not a scientific FAIL.

## Camera Probe EXP01 — 2026-08-13
**Artifact:** `BF3VR_VU_EXP01_KEYED_RESULT_20260813_035946.zip`
**Class:** PROVEN engine-camera control baseline.

VeniceEXT CameraEntity stages exercised roughly 3 s each:
`CONTROL_ONLY -> WORLD_X +0.25 -> WORLD_Y +0.25 -> WORLD_Z +0.25 -> LOCAL_LEFT +0.25 -> LOCAL_FORWARD +0.25 -> YAW +15 -> PITCH +15 -> ROLL +15 -> FOV 70 -> FOV 110 -> RELEASE`.

Meaning: CameraEntity/LinearTransform is an actual control surface, not merely exposed metadata.

## v1.8 / v1.9 GPU/OpenXR bridge
**Class:** PROVEN infrastructure.

Established world-locked OpenXR display and x86 D3D11 -> x64 GPU transport. Historical v1.9.1 is the protected infrastructure ancestor for later discovery branches, including shared GPU texture/keyed synchronization.

## v1.10 CAMERA / PROJECTION DISCOVERY
**Class:** PASSIVE discovery.

Kept the proven GPU/OpenXR bridge and added read-only D3D11 observation around constant buffers/shaders/Map/Unmap. This branch led to the main 0x160 camera packet and downstream families.

## v1.12.x CameraEntity HMD Center
**Class:** PROVEN camera/body control.

Quest HMD relative pose -> local transport -> VeniceEXT CameraEntity. v1.12.2/v1.12.3 produced the important user/runtime result: camera follows the soldier while HMD yaw/pitch/roll/XYZ controls head/world view independently.

## v1.12.4 self-body
**Class:** PROVEN narrow result.

Head bone 45 can be hidden by transform-scale control, enabling a self-body path without keeping the head mesh in view.

## v1.12.5 FirstPersonTransform oracle
**Class:** NEGATIVE / DISPROVEN as visible weapon owner.

Large synthetic position/rotation changes reached the hook but the expected visible weapon/viewmodel motion did not follow.

## v1.15 two-eye OpenXR family
**Class:** PROVEN transport/projection capability.

Established a true two-eye `XrCompositionLayerProjection` path. Does not by itself prove same-simulation-frame stereo.

## AER alternating-eye renderer
**Class:** CAPABILITY PROOF + FINAL-PATH FALSIFICATION.

What it proved:
- distinct eye geometry exists;
- L/R images can reach OpenXR;
- depth/parallax is visible.

Why it was rejected:
- eyes belonged to different game frames / tracking sequences;
- preserved example LEFT poseSeq=3998, RIGHT poseSeq=4246;
- visual flicker, temporal tearing and divergent weapon poses.

## v1.20 stereo coherence family
**Artifact:** `BF3VR_NATIVE_MVP_RESULT_v1_20_STEREO_COHERENCE_20260814_235058.zip`
**Class:** INCOMPLETE / NOT FINAL.

Historical logs include repeated `COHERENCE_END ... state=INCOHERENT`; later variants did not promote this family to a GOLDEN.

## v1.23 / v1.24 PAIR-POSE LATCH
**Class:** IMPORTANT causal scheduling evidence, not final solution.

v1.23 exposed that adjacent published eye frames could carry radically different pose sequences. v1.24 latched one tracking sample across LEFT+RIGHT, fed the same pose to VeniceEXT CameraEntity and x86 eye surgery, and rejected mismatched pairs. User acceptance still failed; do not reopen broad F-key calibration.

Historical v1.24 controls included F2 CS, F3 PS, F4 VS, F5 delta/exact, F6 IPD, F7 sign, F8 recenter, F9 body and F10 old pass gate. These are diagnostic history, not a resume plan.

## v1.22 downstream coherent-eye family
**Class:** STRONG causal evidence.

`ordinal 6 / NEAREST_PRE_CS` reached main + CS + PS + VS eye state and marker `FIRST_FULL_COHERENT_EYE_READY`; shadows improved. This supports downstream inverse-VP/deferred state as part of the stereo artifact chain.

## `+0x2A3020` render reentry
**Class:** FALSIFIED.

Produced stretched/deferred-looking incomplete output rather than a full second RenderView/world render.

## Right-controller aim proof v1.0.1
**Class:** PARTIAL transport/integration evidence; downstream.

Quest RIGHT pose -> OpenXR x64 helper -> UDP 32182 -> VeniceEXT -> `SoldierWeaponsComponentData.aimDir` using the external-aim path. Requires `useExternalAimDir`. No x86 injector required for this concept. End-to-end visible weapon/ballistics proof was not achieved, and one test produced no useful headset image. Do not make it the active renderer gate.

## NVAPI STEREO BOOT GATE ORACLE v1.0 / v1.1.0
**Class:** PROVEN boot-path observation, not native-stereo falsification.

v1.0 showed post-start runtime enable OFF/ON did not change the observed schedule and BF3 queried `NvAPI_Stereo_IsEnabled` at startup. v1.1.0 forced enabled before VU startup. Frostbite-side `StereoEnable` remained a separate condition, so native scheduler existence stays supported but not the implementation path.

## Beta/PDB archaeology
**Artifacts/tools:** `BF3VR_PDB_ORACLE v0.1.0`, `JUL13 XREF ORACLE v1.1.0`, `REFLECTION ORACLE v2.0.0 -> v2.0.1`.

v2.0.1 retained approximately 12,851 FieldInfo candidates, 1,313 validated classes and 7,262 fields. The Open Beta server PDB is useful as an architecture dictionary, not as byte-identical retail renderer code.

## Porous ingest
**Artifact:** `_POROUS_OUT/BF3VR_POROUS_RESULT_20260814_201811.zip`
**Class:** SUPPORTING CORPUS.

## TOTAL RECON / BLOODHOUND / Observatory
**Class:** FROZEN infrastructure / archive.

Useful for corpus/static census and narrow passive counters. Not the primary path because broad orchestration repeatedly introduced failure modes before the targeted renderer question.

Historical lab/result references include:
- `C:\GOG Games\Far Cry 2\BF3VR_BLOODHOUND_LAB_v1.0`
- `RESULTS\RUN_FULL_AUTOPSY_V11_TURBO_20260817_053402`

Treat these as historical locations; verify on resume.

## v2.2 OBSERVATORY_DEEP
**Class:** PROVEN parent / depth blocker discovery.

Direct tested shared depth path failed:
`DEPTH_SHARED_CREATE_FAILED 2560x1440 srcFmt=44 shareFmt=44 hr=0x80070057`.
Format 44 is `R24G8_TYPELESS`.

This led to the private typeless -> SRV -> typed shared carrier architecture.

## v2.3.0 DEPTH_TRANSPORT
**Class:** NOT TESTED.

x86 build failed on `snprintf_s` and missing `V2ReleaseDepthSource`.

## v2.3.1 BUILD/RUNNER FIX
**Class:** NOT TESTED.

Native compile issues fixed, but critical preflight failed because CMD delayed expansion corrupted `!` inside a PowerShell regex lookbehind.

## v2.3.2 PREFLIGHT FIX
**Class:** NOT TESTED runtime; build progress.

Preflight PASS and x86 build PASS. XR64 compilation then failed only inside project source on `snprintf_s` and `snap`.

## v2.3.3 XR64 BUILD FIX
**Class:** INFRASTRUCTURE PASS / DEPTH HYPOTHESIS NOT TESTED.

Proved:
- preflight PASS;
- x86 build PASS;
- XR64 build PASS;
- XR session creation.

The runner then blocked client launch waiting for fresh server log/Zeus registration. Server log stayed 0 bytes. No graphical BF3 depth experiment ran.

## v2.3.4 SERVER NONBLOCK FIX
**Class:** PREPARED / UNRUN in master handoff.

Renderer/native/XR sources are byte-identical to v2.3.3. Only runner orchestration changes: server readiness becomes telemetry; after 7 s the VU client launches regardless.

**Exact resume experiment.** Expected result family: `BF3VR_V234_DEPTH_TRANSPORT_RESULT_*.zip`.
