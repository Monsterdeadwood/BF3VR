# BF3VR — FROZEN RUNTIME BASELINE

Updated: 2026-08-24.

## STATUS
**FROZEN / STOPPED.** This is a resume contract, not authorization for new LIVE work.

## NO PLAYABLE GOLDEN CLAIM
No BF3 build is currently promoted as a protected, reproducible, fully playable stereo GOLDEN. Historical MVP/AER/coherence/deep variants are evidence and donors, not an active shipping baseline.

## PROTECTED INFRASTRUCTURE FACTS
The following foundations should not be rebuilt from scratch:
- Venice Unleashed historical baseline build 20939;
- VeniceEXT 1.16.0;
- CameraEntity/LinearTransform control path works;
- body-follow + HMD 6DoF reached actual BF3 camera;
- x86 D3D11 -> x64 shared GPU -> OpenXR color transport works;
- true two-eye `XrCompositionLayerProjection` path exists;
- main 0x160 / 352-byte camera packet was numerically correlated;
- downstream inverse-VP PS/VS/CS camera families were identified;
- AER can make distinct eye geometry but is temporally incoherent as a final renderer.

## LAST EXECUTED LINEAGE
`v2.3.3 XR64 BUILD FIX`

Infrastructure PASS:
- preflight
- x86 native build
- XR64 build
- XR session creation

Scientific verdict: **NOT TESTED** for depth transport because the graphical BF3 client never launched; runner waited on server-log/Zeus readiness and the fresh server log stayed 0 bytes.

## EXACT PREPARED SUCCESSOR
`v2.3.4 SERVER NONBLOCK FIX`

Renderer/depth/XR sources are unchanged from v2.3.3. Runner-only delta:
- start XR64
- kill stale `vu.exe`
- start dedicated Server 1
- wait 7 seconds
- launch VU client regardless of log/Zeus state
- inject
- run depth experiment

Expected result family: `BF3VR_V234_DEPTH_TRANSPORT_RESULT_*.zip`.

## DEPTH TRANSPORT DESIGN TO PRESERVE
Direct tested `R24G8_TYPELESS` sharing failed in v2.2 with `E_INVALIDARG`.

Prepared v2.3 design:
`BF3 scene depth -> private R24G8_TYPELESS -> R24_UNORM_X8_TYPELESS SRV -> fullscreen conversion -> typed shared carrier -> NT shared handle + keyed mutex -> XR64`.

Carrier probe order:
`R32_FLOAT -> R16_UNORM -> R16_FLOAT -> R8G8B8A8_UNORM`.

Depth semantic must be latched with the same immutable producer generation:
- `LINEAR_Z` for float carriers
- `RAW_ZN` for UNORM fallback

## RESUME MUTATION RULE
If explicitly resumed:
1. read `docs/SYNC.md`, `docs/NEXT.md`, `research/RESULT_INDEX.md`;
2. search preserved artifacts for a later v2.3.4 result before rebuilding;
3. recover/verify exact v2.3.4 package/source identity;
4. run unchanged;
5. inspect depth gates D3-D7 before visual warp quality;
6. one intrusive mutation at a time only after the gate verdict.

## DO NOT REGRESS
- do not return to alternating game-frame eyes;
- do not rediscover CameraEntity;
- do not use `+0x2A3020` as full RenderView reentry;
- do not patch only View;
- do not restart broad F-key/NVAPI tuning;
- do not block VU client launch on server diagnostics;
- do not mix controller/weapon changes into the depth run.
