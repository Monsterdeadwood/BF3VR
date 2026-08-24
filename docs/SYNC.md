# BF3VR — STATE SYNC

Snapshot reconciled: 2026-08-24.

Primary recovery source: `BF3VR_MASTER_HANDOFF_FULL_20260816.md`
- library size: 20,979,007 bytes
- lines: 335,611
- SHA256: `8F70FD7389BFB86169308AC2ADBCFA769218D47714497F83845DB1D9BCF90D85`

The normalized sections 0–25 of that handoff supersede contradictory historical appendix comments. The giant handoff is intentionally not duplicated wholesale into Git history; its normalized engineering state is now decomposed into repository documents.

## PROJECT STATUS
**FROZEN / STOPPED.** BF3VR is not an active research lane. No new LIVE budget is authorized until explicit resume.

## LATEST EXECUTED RESULT
`v2.3.3 XR64 BUILD FIX`.

Proved:
- PRE-FLIGHT PASS
- x86 native build PASS
- XR64 build PASS
- XR64 session created / PID obtained

Not tested:
- graphical BF3 client never launched;
- depth source/carrier/transport did not run;
- headset depth-reproject hypothesis has no verdict.

Root cause: runner incorrectly waited for fresh non-empty dedicated-server log / Zeus registration. Server log remained 0 bytes.

## PREPARED / UNRUN AT HANDOFF
`v2.3.4 SERVER NONBLOCK FIX`.

Only runner choreography changed from v2.3.3:
`start XR64 -> kill stale vu.exe -> start Server 1 -> wait 7 s -> launch VU client regardless of Zeus/log -> inject -> run depth experiment`.

Renderer/depth/XR code unchanged. Expected result family: `BF3VR_V234_DEPTH_TRANSPORT_RESULT_*.zip`.

## PROVEN
- CameraEntityData/TakeControl controls actual engine camera.
- body-follow + HMD 6DoF reached BF3 camera.
- head bone 45 hide works.
- x86 D3D11 -> x64 -> OpenXR GPU color transport works.
- true two-eye OpenXR projection path exists.
- main camera CB is 0x160 / 352 bytes with correlated View/Projection/VP/rotation-only-VP/camera-position layout.
- downstream PS/VS/CS inverse-VP families exist and affect deferred/shadow coherence.
- AER can produce and transport geometrically distinct eye images.

## FALSIFIED / CLOSED
- alternating frame N / frame N+1 eyes as final renderer;
- `+0x2A3020` as full RenderView reentry;
- View-only camera surgery as a coherent final eye patch;
- `Client:UpdateFirstPersonTransform` as proven visible weapon owner;
- dedicated-server PDB renderer byte transfer to retail;
- direct tested R24G8_TYPELESS shared-depth creation path;
- post-start NVAPI toggle as sufficient schedule control;
- broad F-key tuning as resume strategy;
- TOTAL RECON as primary active path;
- blocking client launch on server-log/Zeus readiness.

## CURRENT FINALISTS IF RESUMED
1. exact v2.3.4 typed depth transport;
2. after G7 PASS, depth semantics / reverse-Z / projection reconstruction;
3. then disocclusion/near geometry and viewmodel policy;
4. controllers/ballistics last.

## CONCRETE TARGETS
Main camera packet historical runtime labels:
- Map `+0x2A2143`
- Unmap `+0x2A2240`
- size 0x160
- `+0x30` View
- `+0x70` Projection
- `+0xB0` Projection*View
- `+0xF0` rotation-only VP / sky family
- `+0x140` camera world position

Downstream PS/VS:
- Map `+0x2AC936`
- PS Unmap `+0x2AC1ED`
- VS Unmap `+0x2AC197`
- size 12800
- matrix `+0x130`

Downstream CS:
- Map `+0x2AE8EE`
- Unmap `+0x2AE96D`
- size 65536
- matrix `+0x000`

Dead reentry:
- `+0x2A3020`

Aim candidates:
- AimDir `+0x0060`
- UseExternalAimDir `+0x01D4`
- AuthoritativeEyePosition `+0x007C`
- DisableAiming `+0x007D`
- FirstPersonCameraData.Offset `+0x0010`
- FirstPersonCameraData.Rotation `+0x0040`

Caution: `+0x2A...` are historical runtime labels. Re-establish exact module identity before any reuse.

## LAST ACTIVE GATE BEFORE FREEZE
One immutable BF3 center frame plus full-resolution scene depth must cross x86 -> XR64 and drive both eyes without alternating game frames.

Prepared v2.3 transport:
`R24G8_TYPELESS source -> private typeless copy -> R24_UNORM_X8_TYPELESS SRV -> GPU conversion -> typed shared carrier -> NT shared handle + keyed mutex -> XR64`.

Carrier probe order:
`R32_FLOAT -> R16_UNORM -> R16_FLOAT -> R8G8B8A8_UNORM`.

## CURRENT GATE
**NONE while frozen.**

Exact resume gate: **v2.3.4 G3-G7 typed depth transport**.

## NEXT
Read `docs/NEXT.md`. Do not build a new analyzer before checking for an existing v2.3.4 RESULT in preserved archives.

## METHOD ALREADY USED
- VeniceEXT CameraEntity / 6DoF experiments
- x86/x64 shared GPU bridge
- OpenXR two-eye projection
- D3D11 constant-buffer census and Map/Unmap tracing
- AER / pairlock / pose-latch families
- downstream PS/VS/CS inverse-VP mutations
- NVAPI startup oracle
- beta/PDB/reflection archaeology
- PDB symbol transfer attempt
- Porous/Total Recon/Bloodhound/Observatory corpus infrastructure
- controller external-aim branch
- depth-source/shared-carrier branch

## CROSS-BRANCH RULE
On resume: STATE SYNC first, import newer remote evidence, never silently overwrite conflicting PROVEN, and serialize intrusive mutations.
