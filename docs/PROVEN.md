# BF3VR — PROVEN

Updated: 2026-08-27 after direct recovery of FULL-VR V42/V43/V431 status/log evidence. This file records narrow accepted facts only; visually rejected architectures belong in `FALSIFIED.md` even when their plumbing worked.

## Native Two-Key same-Present scheduler — strongest causal renderer proof
Artifact: `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`.

Three causal phases were executed with no OpenXR, CameraEntity, AER or matrix patch:
- A: `stereoEnable=false`, no forced NvAPI activation.
- B: `stereoEnable=true`, NvAPI not forced.
- C: `stereoEnable=true` plus forced NvAPI `IsActivated=true`.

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

**PROVEN causal statement:** in the tested BF3/VU runtime, Frostbite `stereoEnable=true` alone is insufficient, but combining it with an activated NV stereo gate makes the renderer enter alternating LEFT/RIGHT eye states inside the same Present interval while independent render-work metrics approximately double.

This is a native scheduler proof, not yet exact L/R image-resource or finished OpenXR proof.

## V42 / V431 center-frame OpenXR integration plumbing
Artifacts:
- `BF3VR_FULL_VR_V42_RESULT_20260817_004216.zip`
- `BF3VR_FULL_VR_V431_RESULT_20260817_011423.zip`

Across these successful plumbing runs the following were actually live:
- OpenXR session;
- target BF3 swapchain capture;
- center camera acquisition;
- scene-depth selection;
- center-frame publication;
- visible BF3 feed in OpenXR;
- same-tick center-color/depth stereo reprojection;
- projection closure;
- Right Touch actions and pose;
- stable engine aim path;
- head-camera integration;
- stable first-person viewmodel telemetry/readback.

V431 additionally recorded 84 head-lock markers, zero HMD sanity rejects and thousands of viewmodel rotation markers while the pipeline remained live.

**PROVEN scope:** BF3 center color+depth, camera, Touch and aim state can be integrated into the existing x86->x64 OpenXR transport in one live pipeline.

**Important limit:** these facts do NOT prove hidden-surface-correct binocular geometry. V42/V431 explicitly used one center simulation image plus reprojection and did not use native dual-geometry reentry. The final visual adequacy of that architecture is falsified separately in `FALSIFIED.md`.

## V43 infrastructure diagnosis
Artifact: `BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip`.

The run reached OpenXR, target swapchain, Right Touch pose/actions, head-camera, aim and viewmodel telemetry but failed center/depth/visual closure because the D3D11 observer failed to enable the Draw hook:
`MH_EnableHook Draw idx=13 ... failed=9`, followed by a fatal observer installation failure.

**PROVEN narrow statement:** V43 was an observer-core infrastructure regression, not a scientific renderer-negative result.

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

Right-controller action/pose transport and stable engine-aim plumbing are proven in V42/V431, but end-to-end physical Touch-owned visible weapon transform and ballistic ownership remain open.

`weaponTransform` remains useful as a read-only muzzle/aim oracle.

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

The Two-Key runtime result upgrades this from merely architectural vocabulary: a native eye-state scheduler is causally observed in retail/VU runtime, although exact image resource ownership remains open.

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

The exact prepared v2.3.4 package remains preserved as fallback. The later Two-Key native scheduler is the primary architecture, while the V431 visual result establishes that one-center-frame depth reprojection is not acceptable as final normal VR.
