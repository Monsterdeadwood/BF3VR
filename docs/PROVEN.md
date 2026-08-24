# BF3VR — PROVEN

Updated: 2026-08-24 from the 2026-08-16 master handoff plus preserved runtime evidence through 2026-08-18.

## Native Two-Key same-Present scheduler — strongest latest proof
Artifact: `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`.
Oracle: `BF3VR TWO-KEY NATIVE STEREO ORACLE v0.1.0`.

Three causal phases were executed with no OpenXR, CameraEntity, AER or matrix patch:
- A: `stereoEnable=false`, no forced NvAPI activation.
- B: `stereoEnable=true`, no forced NvAPI activation.
- C: `stereoEnable=true` plus forced NvAPI `IsActivated=true`.

Runtime settings were writable and restored after the test.

Observed controls:
- B produced L/R eye switches `0/0` and approximately control-level render work.

Observed full gate:
- `nvSetEyeL=4079`
- `nvSetEyeR=4079`
- `eyeOppositeSamePresent=7750`
- `PhaseC_ForcedIsActivated=408`
- draws/present ~2.00x control
- clearDS/present ~2.00x control
- fullRT/present ~1.99x control

**PROVEN causal statement:** in the tested BF3/VU runtime, Frostbite `stereoEnable=true` by itself is insufficient, but combining it with an activated NV stereo gate causes the renderer to enter alternating LEFT/RIGHT eye states inside the **same Present interval**, accompanied by approximately doubled independent render-work metrics.

Status remains `SAMEFRAME_DUAL_EYE_STRONG_CANDIDATE`, not finished VR: exact L/R image resources and their simulation/pose identity are still open.

## Engine camera ownership
Working chain:
`CameraEntityData -> EntityManager:CreateEntity -> Init(Realm_Client,true) -> FireEvent("TakeControl")`.

Proven behavior:
- high-priority CameraEntity can take camera control;
- absolute transforms can be applied;
- HMD yaw/pitch/roll and XYZ reached the actual BF3 camera;
- body-follow worked while HMD rotation remained independent from mouse/body;
- head bone 45 can be hidden for self-body / first-person work.

Historical visual/runtime basis: v1.12.x camera family, especially v1.12.2/v1.12.3.

## x86 -> x64 -> OpenXR GPU color transport
BF3 x86 D3D11 output can cross into a separate x64 OpenXR side and display through Quest/OpenXR.

Historical v1.9.1 baseline included:
- named D3D11 shared texture transport;
- cross-process GPU transport;
- keyed-mutex synchronization;
- world-locked OpenXR display path;
- sustained frame flow in successful runs.

Do not reopen “can BF3 pixels reach OpenXR?” as a research question.

## True two-eye OpenXR projection path
The v1.15 family established a real two-eye `XrCompositionLayerProjection` path. Geometrically distinct eye images were produced and delivered to OpenXR.

This proves OpenXR stereo transport capability, independent of whether a particular BF3 renderer schedule is coherent.

## Main 352-byte D3D11 camera packet
Historical runtime attribution:
- Map caller `+0x2A2143`
- Unmap caller `+0x2A2240`
- ByteWidth `0x160` / 352 bytes
- historical bind VS slot 2

Numerically correlated layout:
- `+0x30` View `float4x4`
- `+0x70` Projection `float4x4`
- `+0xB0` Projection*View `float4x4`
- `+0xF0` Projection*rotation-only-view `float4x4`
- `+0x140` camera world position

A coherent eye patch must update dependent camera matrices and camera position together. Patching only View is not a valid final design.

Caution: `+0x2A...` are historical runtime labels, not automatically reusable RVAs of the small on-disk `vu.exe`. Future runtime attribution must record allocation base, mapped image path, SizeOfImage, PE timestamp and true RVA.

## Downstream inverse-VP / deferred families
PS/VS family:
- Map `+0x2AC936`
- PS Unmap `+0x2AC1ED`
- VS Unmap `+0x2AC197`
- ByteWidth 12800
- interesting matrix `+0x130`

CS family:
- Map `+0x2AE8EE`
- Unmap `+0x2AE96D`
- ByteWidth 65536
- interesting matrix `+0x000`
- CS0

v1.22 `ordinal 6 / NEAREST_PRE_CS` reached main + CS + PS + VS eye mutation and emitted `FIRST_FULL_COHERENT_EYE_READY`; shadows improved. This strongly links downstream inverse-VP state to deferred/light/shadow stereo artifacts.

## AER value retained
Alternating-eye rendering proved:
- LEFT and RIGHT geometrically distinct images can be rendered;
- the two images can reach OpenXR;
- binocular depth/parallax can be visible.

AER itself is not the final renderer because adjacent game frames were temporally incoherent.

## Self-body
Head bone 45 hide is proven in the self-body branch.

## Weapon / aim candidate evidence
Reflection retained:
- `SoldierWeaponsComponentData.AimDir +0x0060`
- `UseExternalAimDir +0x01D4`
- `AuthoritativeEyePosition +0x007C`
- `DisableAiming +0x007D`
- `FirstPersonCameraData.Offset +0x0010`
- `FirstPersonCameraData.Rotation +0x0040`

`weaponTransform` remains useful as a read-only muzzle/aim oracle. End-to-end controller ballistics and visible weapon ownership are not yet proven.

## Frostbite native-stereo architecture vocabulary
Open Beta PDB/reflection supports these architecture concepts:
- `WorldViewStereoMode`
- `WorldViewDesc`
- `WorldRenderModule::setupViews`
- `RenderView::buildProjectionMatrix`
- `RenderView::updateMatrices`
- `RenderView::setStereoSeparation`
- `RenderView::setStereoConvergence`
- `DxRenderer::updateNvStereo`
- `DxRenderer::setActiveStereoEye`
- `ClientCameraManager::buildRenderViewParams`
- `WorldRenderer::drawRootView`

The Two-Key runtime result upgrades this from merely architectural vocabulary: a native eye-state scheduler is now causally observed in retail/VU runtime, although exact image resource ownership remains open.

## Reverse-SDK RenderView structure — lineage evidence
JetSpeedBF3 reverse-SDK lineage preserves a useful relative layout candidate:
- `RenderViewDesc +0x64 stereoSeparation`
- `+0x68 stereoConvergence`
- RenderView matrices at `+0x200..+0x440`
- candidate RenderView size `0x480`
- GameRenderViewParams current/previous RenderView at `+0x000/+0x480`.

Treat this as source/lineage evidence until retail runtime object identity is established.

## Beta/PDB archaeology corpus
Preserved reflection scale:
- ~12,851 FieldInfo candidates;
- ~1,313 validated classes;
- ~7,262 fields.

The Open Beta server PDB remains valuable as a dictionary of Frostbite names/signatures and conceptual call chains. Server renderer bodies are not trusted for byte transfer.

## Depth fallback precursor facts
In v2.2, direct creation/sharing of the tested `R24G8_TYPELESS` path failed with `hr=0x80070057 (E_INVALIDARG)` at 2560x1440. This motivated the private-typeless -> typed-carrier design.

The exact prepared v2.3.4 package remains preserved as fallback, but the later Two-Key native scheduler result is now the primary path.
