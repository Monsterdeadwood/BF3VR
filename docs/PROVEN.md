# BF3VR — PROVEN

Updated: **2026-08-29 after Aug-28 post-Two-Key/HDR result reconciliation.**

This file records narrow accepted facts only. See `research/HDR_R1_RECONCILIATION_20260829.md` for the resolved contradiction around physical binocular disparity.

## Native Two-Key same-Present scheduler

Artifact:
`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`

Causal controls:
- engine stereo OFF;
- engine stereo ON without forced NvAPI activation;
- engine stereo ON plus forced NvAPI `IsActivated=true`.

Full-gate observations:
- `nvSetEyeL=4079`;
- `nvSetEyeR=4079`;
- `eyeOppositeSamePresent=7750`;
- forced activation samples=408;
- draws/present approximately 2.00x control;
- depth clears/present approximately 2.00x;
- full-size RT work approximately 1.99x.

**PROVEN:** the tested BF3/VU renderer enters native LEFT/RIGHT eye epochs inside one Present when both Frostbite stereo and the activated stereo gate are open.

The fake eye handle in this experiment did not forward fake `SetActiveEye` state to the real NVIDIA driver. Therefore the doubled render work is Frostbite/application behavior, not evidence that NVIDIA generated a hidden second eye for us.

## Stable major eye ordering / completion epochs

Recovered post-Two-Key result analysis across multiple runs establishes stable complete major-pair ordering:

```text
LEFT major -> RIGHT major
```

Boundary instrumentation observes substantial renderer work under both eye identities. The eye completion boundary is sufficiently stable to capture each eye before the shared logical image resource is overwritten/reused.

## Complete same-Present FP16 HDR world eye checkpoint

Artifact:
`BF3VR_NATIVE_HDR_SNAPSHOT_RESULT_20260828_181930.zip`

Exact recovered result observations:

```text
HDR_SNAPSHOTS                  = 4
HDR_PAIRS                      = 2
HDR_PAIRS_BYTE_DIFFERENT       = 2
HDR_PAIRS_BYTE_IDENTICAL       = 0
HDR_AMBIGUOUS_MAJOR_CANDIDATES = 0
HDR_NO_CANDIDATE_MAJOR_EPOCHS  = 0
```

Same logical resource in that process:

```text
F = 0x3078B9F4
2560 x 1440
DXGI_FORMAT_R16G16B16A16_FLOAT
bind 0xA8 = SRV | RTV | UAV
```

Eye workload:
- LEFT ~595 draws;
- RIGHT ~635-636 draws.

Saved previews contain complete lit BF3 world imagery:
- world geometry;
- weapon/hand;
- tunnel/rocks;
- fog/smoke/fire;
- lighting;
- materials.

They are not false-color G-buffer/debug images.

**PROVEN:** complete lit-world FP16 LEFT and RIGHT checkpoints exist inside one native Frostbite stereo Present.

## Same logical resource may carry different eye images serially

The HDR pair uses the same logical resource identity for LEFT and RIGHT snapshots while hashes differ.

Therefore:

```text
resource pointer identity != eye image identity
```

Persistent separate Frostbite `TextureLeft` and `TextureRight` resources are not required for a valid serial-stereo extraction architecture.

## HDR semantic role / stock pipeline participation

Recovered HDR provenance counters:

```text
HDR_PS_SRV_READS   = 85
HDR_CS_UAV_WRITES  = 82
HDR_COPY_EVENTS    = 0
HDR_RESOLVE_EVENTS = 0
```

**PROVEN narrow statement:** the captured FP16 resource participates in stock shader read/write processing around the eye pipeline and is not merely an inert copied debug surface.

## Same-Present L/R difference is not ordinary adjacent-frame motion

Recovered measurements:

```text
P6868 L <-> R: horizontal ~20.015 px, vertical ~0.003 px
P6869 L <-> R: horizontal ~20.019 px, vertical ~0.002 px
P6868 LEFT <-> P6869 LEFT temporal: horizontal ~0.002 px
```

**PROVEN narrow statement:** the measured L/R difference is associated with opposite native eye epochs rather than ordinary camera movement between the two sampled Presents.

Important limit: this does not, by itself, prove physical Quest-correct `1/Z` disparity. That stronger claim is deliberately not listed as PROVEN here.

## CameraEntity center-camera ownership

Working chain:
`CameraEntityData -> EntityManager:CreateEntity -> Init(Realm_Client,true) -> FireEvent("TakeControl")`.

Proven behavior:
- high-priority CameraEntity can take actual BF3 camera control;
- absolute transforms work;
- HMD yaw/pitch/roll and XYZ reach the camera;
- body-follow works while HMD rotation remains independent from mouse/body;
- head bone 45 can be hidden.

Canonical center ownership:

```text
CENTER_CAMERA = BODY * HMD_CENTER
```

The HMD center transform is applied exactly once.

## x86 -> x64 -> OpenXR GPU transport

Proven historical capability:
- BF3 x86 D3D11 pixels can cross to x64 OpenXR;
- shared/named D3D11 GPU texture paths have worked;
- keyed synchronization has worked;
- real BF3 frames reached Quest/OpenXR.

Do not reopen “can BF3 pixels reach OpenXR?” as a primary question.

## True two-eye OpenXR projection infrastructure

The historical v1.15 family established an actual two-view `XrCompositionLayerProjection` submission path. This proves the transport/compositor capability independently of whether a particular BF3 render schedule or optics model is correct.

## Main 352-byte D3D11 camera packet

Historical runtime attribution:
- Map caller `+0x2A2143`;
- Unmap caller `+0x2A2240`;
- ByteWidth `0x160` / 352 bytes;
- historical VS slot 2.

Correlated layout:
- `+0x30` View;
- `+0x70` Projection;
- `+0xB0` Projection*View;
- `+0xF0` rotation-only projection/view family;
- `+0x140` camera world position.

A coherent eye-camera mutation must keep dependent camera state mathematically consistent. These historical `+0x2A...` labels are not automatically current `vu.exe` retail RVAs.

## Downstream inverse-VP / deferred families

PS/VS family:
- Map `+0x2AC936`;
- PS Unmap `+0x2AC1ED`;
- VS Unmap `+0x2AC197`;
- ByteWidth 12800;
- matrix `+0x130`.

CS family:
- Map `+0x2AE8EE`;
- Unmap `+0x2AE96D`;
- ByteWidth 65536;
- matrix `+0x000`.

Historical v1.22 coherent-eye work linked these families to deferred/light/shadow stereo state. They remain validation knowledge, not the preferred production mutation mechanism if an upstream native per-eye view owner can generate them correctly.

## V42 / V431 integration plumbing

Artifacts:
- `BF3VR_FULL_VR_V42_RESULT_20260817_004216.zip`;
- `BF3VR_FULL_VR_V431_RESULT_20260817_011423.zip`.

Proven reusable plumbing includes:
- OpenXR session/swapchain path;
- BF3 color/depth capture plumbing;
- center camera;
- Right Touch actions/pose;
- engine aim path;
- head-camera integration;
- x86->x64 transport.

Their center-frame depth-warp final renderer is falsified separately.

## V43 infrastructure diagnosis

`BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip` was PARTIAL because the D3D11 observer Draw hook failed to enable (`MH_EnableHook ... failed=9`).

**PROVEN:** that result is an observer-core infrastructure failure, not a renderer-architecture negative.

## AER retained capability proof

AER proved that geometrically distinct eye images can be produced and sent through OpenXR. It remains falsified as final stereo because adjacent frames can carry different simulation/HMD generations.

## Weapon / aim plumbing retained

Reflection candidates retained:
- `SoldierWeaponsComponentData.AimDir +0x0060`;
- `UseExternalAimDir +0x01D4`;
- `AuthoritativeEyePosition +0x007C`;
- `DisableAiming +0x007D`;
- `FirstPersonCameraData.Offset +0x0010`;
- `FirstPersonCameraData.Rotation +0x0040`.

Right-controller action/pose transport and stable engine-aim plumbing are proven historically. Physical Touch-owned visible weapon transform and ballistic ownership remain open and are downstream of renderer closure.

## Frostbite semantic vocabulary retained as candidate evidence

Beta/PDB/reverse-SDK lineage provides useful names:
- `WorldViewStereoMode`;
- `WorldViewDesc`;
- `WorldRenderModule::setupViews`;
- `RenderView::buildProjectionMatrix`;
- `RenderView::updateMatrices`;
- `RenderView::setStereoSeparation`;
- `RenderView::setStereoConvergence`;
- `DxRenderer::updateNvStereo`;
- `DxRenderer::setActiveStereoEye`;
- `ClientCameraManager::buildRenderViewParams`;
- `WorldRenderer::drawRootView`.

These are candidate generators. Exact retail/VU object identity, ABI and field semantics are still required for the current optics seam.