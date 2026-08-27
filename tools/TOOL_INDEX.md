# BF3VR — TOOL / PACKAGE INDEX

Updated: 2026-08-27. A named package is not automatically a successful RESULT. Reuse proven lineage before building replacements.

## Bootstrap / collectors
### `BF3VR_MINIMAL_KIT.zip`
Historical minimal project kit.

### `BF3VR_00_DOWNLOAD_MINIMAL`
Collect/download minimal source material and build `BF3VR_SOURCES_FOR_CHATGPT.zip`.

### `BF3VR_01_COLLECT_LOCAL_MINIMUM`
Collect BF3/VU versions, modules, OpenXR runtime and small VeniceEXT configs.

## Camera / VEXT
### `bf3vr-camera-probe`
Canonical result: `BF3VR_VU_EXP01_KEYED_RESULT_20260813_035946.zip`.
Status: PROVEN CameraEntity translation/rotation/FOV control.

## Native/OpenXR runtime line
### v1.8 / v1.9 / v1.9.1 GPU bridge
x86 BF3 D3D11 -> x64 shared GPU transport -> OpenXR display.
Status: PROVEN.

### v1.10 CAMERA / PROJECTION DISCOVERY
Passive D3D11 constant-buffer/shader/Map/Unmap observation.
Status: parent for 0x160 camera packet discovery.

### v1.12.x CameraEntity HMD center/body
Status: PROVEN 6DoF camera authority.

### v1.15 two-eye OpenXR
Status: PROVEN two-eye projection capability.

### v1.20 / v1.23 / v1.24 coherence families
Status: important scheduling evidence; adjacent-frame/pair-latch variants not accepted as final renderer.

### v1.22 downstream coherent-eye
Main + downstream CS/PS/VS state; key marker `FIRST_FULL_COHERENT_EYE_READY`.
Status: strong causal deferred/shadow evidence.

## FULL-VR integrated line — Aug 17
### `BF3VR_FULL_VR_v4.2_VISUAL_GEOMETRY_FIX_ONECLICK`
Result: `BF3VR_FULL_VR_V42_RESULT_20260817_004216.zip`.
Status: working center-color+depth OpenXR/controller/aim integration; not native dual geometry.

### `BF3VR_FULL_VR_v4.3_PROVEN_HEAD_RIGHT_VIEWMODEL_ONECLICK`
Result: `BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip`.
Status: PARTIAL due D3D11 observer Draw-hook enable failure.

### `BF3VR_FULL_VR_v4.3.1_OBSERVER_CORE_FIX_ONECLICK`
Result: `BF3VR_FULL_VR_V431_RESULT_20260817_011423.zip`.
Status: plumbing live; final one-center depth-warp architecture visually FALSIFIED by disocclusion tearing.

### `BF3VR_FULL_VR_v5.0_REAL_GEOMETRY_STEREO_RIGHT_HAND_ONECLICK`
Result inventory: `BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip`.
Status: actual RESULT exists; payload verdict currently UNKNOWN. Package source contains `V431_FAILURE_POSTMORTEM.txt` and v5 real-geometry/right-hand design.

## Native stereo / Two-Key line — Aug 18
### `BF3VR TWO-KEY NATIVE STEREO ORACLE v0.1.0`
Result: `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`.
Status: strongest causal renderer proof. Both Frostbite stereo and NvAPI activated gate produce same-Present L/R scheduler and ~2x render work.

### Native eye boundary / output / pair / ABI packages
Existing executed lineage:
- `BF3VR_NATIVE_EYE_BOUNDARY_RESULT_20260818_031311`
- `BF3VR_HARDPATCH_SCHEDULER_LOCATOR_v0.1.0`
- render-owner ABI v0.2.x results including `...034635.zip` and `...133837.zip`
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260818_040514.zip`
- `BF3VR_NATIVE_EYE_PAIR_CAPTURE_v0.3.1_PATCH_WINDOWS_SAFE`

Status: DO NOT REBUILD. Recover actual result content first.

## Late v1.24 deep stereo line
Known result families:
- TRUE_STEREO_SHADOW_SAFE `20260817_164231`
- INVVP_CLOSURE `20260817_172925`
- CAUSAL_FORCE `20260817_183956`

Status: executed; final verdict/capture interpretation still COLD-pending.

## Controller / aim
### RIGHT controller aim proof v1.0.1
Quest RIGHT -> OpenXR x64 -> UDP 32182 -> VeniceEXT external aim.
Status: partial historical path.

V42/V431 later prove stable Right Touch action/pose and engine-aim plumbing. Physical visible weapon ownership remains open; V431 offset readback is not physical Touch placement.

## NVAPI / native-stereo archaeology
### NVAPI STEREO BOOT GATE v1.0/v1.1
Historical startup-gate evidence.

### Two-Key oracle
Resolves the key condition: Frostbite `stereoEnable=true` plus activated NvAPI gate are both required in the tested runtime.

## PDB / beta archaeology
- `BF3VR_PDB_ORACLE`
- JUL13 XREF ORACLE
- REFLECTION ORACLE v2.0.1
- `BF3VR_BETA_ARCHAEOLOGIST`

Reflection scale: ~12,851 FieldInfo candidates, ~1,313 validated classes, ~7,262 fields.
Status: candidate-generation corpus; server renderer bytes are not retail hook authority.

## Porous / Total Recon / Bloodhound / Observatory
Status: ARCHIVE / supporting corpus. Reuse narrow evidence only. Do not restart broad infrastructure while exact late RESULT artifacts remain unread.

## Depth branch
v2.2 direct tested shared `R24G8_TYPELESS` path failed `E_INVALIDARG`.

v2.3.x private typeless -> typed shared carrier -> XR64 remains preserved fallback technology.

Exact package:
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`.

Status: FALLBACK ONLY. V431 proves one-center-frame depth reprojection cannot be final normal VR.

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

Use a tool only if it directly reduces the current exact gate. Current gate is COLD recovery of V50 + post-Two-Key native-eye/output/ABI + late v1.24 results, not new instrumentation.
