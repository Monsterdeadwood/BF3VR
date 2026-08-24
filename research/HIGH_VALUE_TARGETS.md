# BF3VR — HIGH VALUE TARGETS

Updated: 2026-08-24 from the master handoff. This is a target map, not permission to mutate all targets.

## Main D3D11 camera packet
Historical runtime attribution:
- Map caller `+0x2A2143`
- Unmap caller `+0x2A2240`
- ByteWidth `0x160` / 352 bytes
- historical VS slot 2

Correlated layout:
- `+0x30` View
- `+0x70` Projection
- `+0xB0` Projection*View
- `+0xF0` Projection*rotation-only-view / sky family
- `+0x140` camera world position

### Rule
Do not patch only View. Any future eye-state intervention must account for dependent matrices and camera position.

### Attribution warning
These `+0x2A...` values are historical runtime labels. Do not treat them as current on-disk `vu.exe` RVAs without proving mapped module identity.

## Downstream PS/VS inverse-VP family
- Map `+0x2AC936`
- PS Unmap `+0x2AC1ED`
- VS Unmap `+0x2AC197`
- ByteWidth 12800
- interesting matrix `+0x130`

## Downstream CS inverse-VP family
- Map `+0x2AE8EE`
- Unmap `+0x2AE96D`
- ByteWidth 65536
- interesting matrix `+0x000`
- CS0

v1.22 `ordinal 6 / NEAREST_PRE_CS` is the strongest historical causal branch tying these families to deferred/shadow coherence.

## Dead render reentry
`+0x2A3020`

Status: FALSIFIED as full RenderView entry. Preserve as a negative landmark only.

## Engine camera chain
`CameraEntityData -> EntityManager:CreateEntity -> Init(Realm_Client,true) -> FireEvent("TakeControl")`.

Status: PROVEN. Do not rediscover.

## Aim / controller reflection candidates
- `SoldierWeaponsComponentData.AimDir +0x0060`
- `UseExternalAimDir +0x01D4`
- `AuthoritativeEyePosition +0x007C`
- `DisableAiming +0x007D`
- `FirstPersonCameraData.Offset +0x0010`
- `FirstPersonCameraData.Rotation +0x0040`

Status: strong candidate family, not final ballistics proof.

## Frostbite native-stereo dictionary
Use Open Beta PDB names as architecture vocabulary:
- `ClientCameraManager::buildRenderViewParams(GameRenderViewParams&)`
- `GameRenderer::updateViewParams(...)`
- `WorldRenderModule::setupViews(...)`
- `WorldRenderModule::createUpdateJob(...)`
- `WorldRenderer::createViewUpdateJobData(...)`
- `WorldRenderer::prepareDispatchLists(...)`
- `WorldRenderer::drawRootView(...)`
- `WorldRenderer::draw(...)`
- `RenderView::buildProjectionMatrix(...)`
- `RenderView::updateMatrices(...)`
- `RenderView::setStereoSeparation(float)`
- `RenderView::setStereoConvergence(float)`
- `DxRenderer::updateNvStereo(...)`
- `DxRenderer::setActiveStereoEye(...)`
- `WorldViewStereoMode`
- `WorldViewDesc`

Server-side renderer bodies are often stubs/stripped. Names useful, bytes not transferable.

## Current depth-transport target
Source:
- full-resolution scene depth, historically `R24G8_TYPELESS` source family.

Prepared transformation:
`source DSV -> private typeless texture -> R24_UNORM_X8_TYPELESS SRV -> fullscreen GPU conversion -> typed shared carrier -> NT handle + keyed mutex -> XR64`.

Carrier candidates in order:
1. R32_FLOAT
2. R16_UNORM
3. R16_FLOAT
4. R8G8B8A8_UNORM

Semantic:
- `LINEAR_Z` for float carrier
- `RAW_ZN` for UNORM fallback

## Resume targeting contract
Before any intrusive runtime patch:
1. identify exact mapped module and true RVA;
2. preserve source/build hashes;
3. prove target passively;
4. write prediction;
5. mutate one thing;
6. restore exactly.
