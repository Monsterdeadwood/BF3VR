# BF3VR — PROVEN

Updated: 2026-08-24 from `BF3VR_MASTER_HANDOFF_FULL_20260816.md`.

## Environment / runtime lineage
- Battlefield 3 / Frostbite 2.
- Venice Unleashed research baseline: build 20939.
- VeniceEXT: 1.16.0.
- Render API: D3D11.
- Meta Quest 3 / Quest Link.
- Windows 10 x64.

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
The project already proved that BF3 x86 D3D11 output can cross into a separate x64 OpenXR side and display through Quest/OpenXR.

Historical v1.9.1 baseline included:
- named D3D11 shared texture transport;
- cross-process GPU transport;
- keyed-mutex synchronization;
- world-locked OpenXR display path;
- sustained frame flow in successful runs.

Do not reopen “can BF3 pixels reach OpenXR?” as a research question.

## True two-eye OpenXR projection path
The v1.15 family established a real two-eye `XrCompositionLayerProjection` path. Geometrically distinct eye images were produced and delivered to OpenXR.

This proves stereo geometry capability, but not that the historical alternating-eye schedule was temporally coherent.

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

Engineering consequence: a coherent eye patch must update dependent camera matrices and camera position together. Patching only View is not a valid final design.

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

These chains carried literal/near-literal inverse(ViewProjection)-type state in historical experiments. v1.22 `ordinal 6 / NEAREST_PRE_CS` reached main + CS + PS + VS eye mutation and emitted `FIRST_FULL_COHERENT_EYE_READY`; shadows improved. This strongly links downstream inverse-VP state to deferred/light/shadow stereo artifacts.

## AER value retained
Alternating-eye rendering proved:
- LEFT and RIGHT geometrically distinct images can be rendered;
- the two images can reach OpenXR;
- binocular depth/parallax can be visible when temporal mismatch is hidden by closing one eye.

Only those capabilities are PROVEN. AER itself is not the final renderer.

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
Open Beta PDB/reflection strongly supports the existence of these architecture concepts:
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

This is architecture/name evidence, not reusable retail addresses.

## Beta/PDB archaeology corpus
Preserved reflection scale:
- ~12,851 FieldInfo candidates;
- ~1,313 validated classes;
- ~7,262 fields.

The Open Beta server PDB remains valuable as a dictionary of Frostbite names/signatures and conceptual call chains.

## Depth-transport precursor facts
In v2.2, direct creation/sharing of the tested `R24G8_TYPELESS` path failed with `hr=0x80070057 (E_INVALIDARG)` at 2560x1440. This causally motivated the v2.3 private-typeless -> typed-carrier design.

The v2.3.3 run proved build/orchestration progress only:
- preflight PASS;
- x86 build PASS;
- XR64 build PASS;
- XR session created.

It did not test runtime depth transport because the game client was never launched.
