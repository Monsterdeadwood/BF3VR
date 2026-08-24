# BF3VR State

Updated: 2026-08-24 from the 20,979,007-byte master handoff `BF3VR_MASTER_HANDOFF_FULL_20260816.md` (SHA256 `8F70FD7389BFB86169308AC2ADBCFA769218D47714497F83845DB1D9BCF90D85`).

## STATUS
**FROZEN / STOPPED.** BF3VR remains intentionally inactive. This sync restores the exact technical state at freeze time; it does not spend new LIVE budget.

## LATEST RESULT
Latest actually executed branch in the master handoff: **v2.3.3 XR64 BUILD FIX**.

It proved infrastructure only:
- preflight PASS;
- x86 native build PASS;
- XR64 build PASS;
- XR64 session created / PID obtained.

The game client never launched because the runner incorrectly gated launch on a fresh non-empty dedicated-server log / Zeus registration. Therefore the depth hypothesis was **NOT TESTED**.

The prepared successor **v2.3.4 SERVER NONBLOCK FIX** changes only orchestration: start XR64, kill stale `vu.exe`, start Server 1, wait 7 s, launch VU client regardless of Zeus/log state, inject and run the depth experiment. Renderer/depth/XR source is unchanged from v2.3.3. No v2.3.4 RESULT is recorded in the master handoff.

## MAIN ARCHITECTURAL STATE
BF3VR had already moved beyond “can BF3 appear in Quest/OpenXR?” and beyond rediscovering the engine camera.

PROVEN before freeze:
- x86 D3D11 -> x64 OpenXR GPU color transport;
- real two-eye `XrCompositionLayerProjection` path;
- `CameraEntityData` + `TakeControl` engine camera authority;
- body-follow + HMD yaw/pitch/roll/XYZ on actual BF3 camera;
- head bone 45 hide for self-body;
- main 0x160 / 352-byte per-view camera packet;
- downstream PS/VS/CS inverse-VP families relevant to deferred/light/shadow coherence;
- geometrically distinct L/R eye images can reach OpenXR.

DISPROVEN as final renderer:
- alternating LEFT frame N / RIGHT frame N+1, because eyes can carry different simulation/HMD poses;
- `+0x2A3020` as a complete RenderView reentry.

## PROVEN ENGINE CAMERA
Ownership chain:
`CameraEntityData -> EntityManager:CreateEntity -> Init(Realm_Client,true) -> FireEvent("TakeControl")`.

The camera can be given an absolute transform; HMD 6DoF reached the game camera and body-follow worked. Do not search for CameraEntity ownership again. It is the center/body/culling camera, not by itself the final per-eye renderer.

## PROVEN MAIN CAMERA PACKET
Historical runtime labels:
- Map caller `+0x2A2143`
- Unmap caller `+0x2A2240`
- ByteWidth `0x160` = 352 bytes
- historical bind VS slot 2

Correlated layout:
- `+0x30` View
- `+0x70` Projection
- `+0xB0` Projection*View
- `+0xF0` Projection*rotation-only-view / sky family
- `+0x140` camera world position

Do not patch only View. Coherent eye state must keep V, P, VP, rotation-only VP and camera position mutually consistent.

Caution: the `+0x2A...` values are historical runtime attribution labels. The on-disk small `vu.exe` observed later does not justify treating them blindly as current-file RVAs. Future proof must log module allocation base, mapped image path, SizeOfImage, PE timestamp and true RVA.

## PROVEN DOWNSTREAM DEFERRED FAMILIES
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

Historical v1.22 `ordinal 6 / NEAREST_PRE_CS` patched main + CS + PS + VS eye state and produced `FIRST_FULL_COHERENT_EYE_READY`; shadows improved, strongly linking these inverse-VP consumers to deferred stereo artifacts.

## AER / PAIR-POSE STATE
AER proved eye geometry and OpenXR delivery, but not temporal coherence. A measured pair carried LEFT poseSeq 3998 and RIGHT poseSeq 4246 on adjacent game frames. User-visible symptoms included flicker, temporal tearing and divergent weapon poses.

v1.24 PAIR-POSE LATCH attempted to freeze one tracking sample across LEFT+RIGHT and reject mismatched pose sequences. This preserved useful evidence but did not become an accepted final renderer.

## WEAPON / AIM STATE
World and weapon/viewmodel projection families differ; weapon policy must remain separate.

`Client:UpdateFirstPersonTransform` accepted large causal shifts but did not move the visible weapon/viewmodel as predicted, so it is not the proven final weapon owner.

Reflection candidates retained:
- `SoldierWeaponsComponentData.AimDir +0x0060`
- `UseExternalAimDir +0x01D4`
- `AuthoritativeEyePosition +0x007C`
- `DisableAiming +0x007D`
- `FirstPersonCameraData.Offset +0x0010`
- `FirstPersonCameraData.Rotation +0x0040`

Right-controller concept tested historically: Quest RIGHT pose -> OpenXR x64 helper -> UDP 32182 -> VeniceEXT -> external AimDir path. End-to-end ballistics/visible weapon ownership remains unproven and stays downstream of renderer correctness.

## NATIVE STEREO / PDB STATE
Open Beta PDB/reflection preserved a valuable architecture dictionary: `WorldViewStereoMode`, `WorldViewDesc`, `WorldRenderModule::setupViews`, `RenderView::setStereoSeparation`, `RenderView::setStereoConvergence`, `DxRenderer::updateNvStereo`, `DxRenderer::setActiveStereoEye`, `ClientCameraManager::buildRenderViewParams`, `WorldRenderer::drawRootView`.

But dedicated-server renderer bodies are often stubs. Byte-level transfer from the server PDB to retail renderer is a DEAD END. Keep names/signatures as conceptual vocabulary only.

The old NVAPI boot-gate showed startup querying and that post-start enable toggles did not change the tested schedule. It did **not** falsify the existence of Frostbite native stereo scheduling because Frostbite-side `StereoEnable` remained false.

## LAST ACTIVE GATE BEFORE FREEZE
**Typed full-resolution scene-depth transport for one immutable center frame, x86 -> XR64, before two-eye synthesis.**

Direct sharing of `R24G8_TYPELESS` in the tested v2.2 path failed with `E_INVALIDARG`. The prepared v2.3.x design is:
`BF3 depth R24G8_TYPELESS -> private typeless copy -> R24_UNORM_X8_TYPELESS SRV -> fullscreen conversion -> typed shared carrier -> NT shared handle + keyed mutex -> XR64`.

Carrier probe order:
1. R32_FLOAT
2. R16_UNORM
3. R16_FLOAT
4. R8G8B8A8_UNORM

Semantic latch must travel with the same immutable frame: `LINEAR_Z` for float carriers, `RAW_ZN` for UNORM fallback.

## CURRENT FINALISTS IF RESUMED
1. Exact `v2.3.4 SERVER NONBLOCK FIX` depth-transport run, unchanged.
2. If transport reaches G7+, depth semantics / reverse-Z / projection reconstruction.
3. Only after that: holes/near geometry, weapon/viewmodel treatment, controllers/ballistics.

## CURRENT GATE
**NONE while frozen.**

Exact resume gate: **v2.3.4 typed depth transport, gates G3-G7 first**.

## NEXT
See `docs/NEXT.md`.
