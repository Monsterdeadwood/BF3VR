# BF3VR — TOOL / PACKAGE INDEX

Updated: 2026-08-24. This index records purpose and verdict. A named tool/package is not necessarily stored in this Git repository.

## Bootstrap / collectors
### `BF3VR_MINIMAL_KIT.zip`
Historical minimal project kit.

### `BF3VR_00_DOWNLOAD_MINIMAL`
Purpose: collect/download minimal source material and build `BF3VR_SOURCES_FOR_CHATGPT.zip`.

### `BF3VR_01_COLLECT_LOCAL_MINIMUM`
Purpose: collect BF3/VU versions, modules, OpenXR runtime and small VeniceEXT configs without copying the whole installation.

Historical supporting archives:
- `BF3VR_SOURCES_FOR_CHATGPT.zip`
- `BF3VR_ADDON_MISSING_FOR_CHATGPT.zip`

## Camera / VEXT
### `bf3vr-camera-probe`
VeniceEXT mod proving CameraEntity translation, rotation and FOV control.
Canonical result: `BF3VR_VU_EXP01_KEYED_RESULT_20260813_035946.zip`.

## Native/OpenXR runtime line
### v1.8 / v1.9 / v1.9.1 GPU bridge
Purpose: x86 BF3 D3D11 -> x64 shared GPU transport -> OpenXR display.
Status: PROVEN infrastructure.

### v1.10 CAMERA / PROJECTION DISCOVERY
Purpose: passive D3D11 constant-buffer/shader/Map/Unmap observation.
Status: discovery parent for the 0x160 camera packet.

### v1.12.x CameraEntity HMD Center
Purpose: bind center/body camera to HMD through VeniceEXT.
Status: PROVEN camera/body 6DoF.

### v1.15 two-eye OpenXR family
Purpose: true `XrCompositionLayerProjection` with two eyes.
Status: PROVEN capability.

### v1.20 stereo coherence
Canonical artifact: `BF3VR_NATIVE_MVP_RESULT_v1_20_STEREO_COHERENCE_20260814_235058.zip`.
Status: incomplete / not final.

### v1.23 / v1.24 PAIR-POSE LATCH
Purpose: latch one pose across LEFT/RIGHT and reject mixed-pose pairs.
Status: useful scheduling evidence; not final renderer.

### v1.22 downstream coherent-eye family
Purpose: patch main + downstream CS/PS/VS camera-dependent state.
Key marker: `FIRST_FULL_COHERENT_EYE_READY`.
Status: strong causal evidence; shadows improved.

## Controller / aim
### RIGHT controller aim proof v1.0.1
Quest RIGHT pose -> OpenXR x64 helper -> UDP 32182 -> VeniceEXT external aim path.
Status: partial downstream evidence; no final visible weapon/ballistics proof.

## NVAPI / native-stereo archaeology
### `NVAPI STEREO BOOT GATE ORACLE v1.0`
Observed startup `NvAPI_Stereo_IsEnabled` behavior and post-start toggle non-effect.

### `NVAPI STEREO BOOT GATE ORACLE v1.1.0`
Forces enabled state before VU startup and records boot path.
Status: boot-path evidence, not full native-stereo proof/falsification.

## PDB / beta archaeology
### `BF3VR_PDB_ORACLE v0.1.0`
PDB inspection/oracle.

### `JUL13 XREF ORACLE v1.1.0`
July 13 2011 lineage xref analysis.

### `REFLECTION ORACLE v2.0.0 -> v2.0.1`
Produced approximately 12,851 FieldInfo candidates, 1,313 validated classes and 7,262 fields.

### `BF3VR_BETA_ARCHAEOLOGIST_v1.0.0.zip`
Read-only beta lineage analyzer: hashes files, parses PE metadata, compares historical builds, scans camera/render/stereo/weapon/PDB/build markers, extracts lightweight docs/config/scripts and produces `BF3VR_BETA_ARCHAEOLOGIST_RESULT_*.zip`.

## Porous / broad corpus
### `BF3VR_POROUS_BATCH_INGEST_v2.0.0`
Historical output: `_POROUS_OUT/BF3VR_POROUS_RESULT_20260814_201811.zip`.
Status: supporting corpus.

### TOTAL RECON / BLOODHOUND / Observatory
Purpose: RTTI/static census, old evidence collection, PDB/beta archaeology, donor searches, passive D3D11 counters, orchestration.
Status: FROZEN INFRASTRUCTURE / ARCHIVE. Reuse narrow components only.

Historical lab:
`C:\GOG Games\Far Cry 2\BF3VR_BLOODHOUND_LAB_v1.0`.

Historical static result:
`RESULTS\RUN_FULL_AUTOPSY_V11_TURBO_20260817_053402`.

## Depth branch
### v2.2.0 OBSERVATORY_DEEP
Parent that exposed direct `R24G8_TYPELESS` shared-depth failure.

### v2.3.0 DEPTH_TRANSPORT
Build failed; hypothesis not tested.

### v2.3.1 BUILD/RUNNER FIX
Native build fixed; preflight broken; hypothesis not tested.

### v2.3.2 PREFLIGHT FIX
Preflight + x86 PASS; XR64 compile failed; runtime not tested.

### v2.3.3 XR64 BUILD FIX
Preflight/x86/XR64 build PASS + XR session created; client never launched because of server-log gate. Depth hypothesis not tested.

### v2.3.4 SERVER NONBLOCK FIX
Prepared/unrun in master handoff. Renderer/depth/XR unchanged from v2.3.3; only launch choreography corrected.
Expected result: `BF3VR_V234_DEPTH_TRANSPORT_RESULT_*.zip`.

## Shared analysis toolchain
Historically relevant:
- Ghidra
- RenderDoc
- TTD
- x64dbg
- ReClass
- Frida
- ApiTrace
- Python
- OpenXR tooling

On resume, use a tool only if it directly reduces the active gate. Do not recreate broad analyzers for already-converged questions.
