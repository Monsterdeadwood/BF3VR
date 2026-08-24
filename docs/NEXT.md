# BF3VR — NEXT

Updated: 2026-08-24 from `BF3VR_MASTER_HANDOFF_FULL_20260816.md`.

## PROJECT STATUS
**FROZEN / STOPPED.** This file defines the exact resume point. It does not authorize new LIVE work until BF3VR is explicitly resumed.

## LAST ACTIVE GATE BEFORE FREEZE
The generic “find stereo” problem was already superseded. The last active architectural question was:

> Can one immutable BF3 center frame plus its full-resolution scene depth cross the x86 -> XR64 boundary reliably and synthesize BOTH eyes without alternating game frames?

Current lineage at freeze:
- `v2.2.0 OBSERVATORY_DEEP` — proven infrastructure parent.
- `v2.3.0 DEPTH_TRANSPORT` — x86 build failure; hypothesis not tested.
- `v2.3.1 BUILD/RUNNER FIX` — native compile fixed; preflight failed.
- `v2.3.2 PREFLIGHT FIX` — x86 PASS; XR64 compile failed.
- `v2.3.3 XR64 BUILD FIX` — x86 PASS, XR64 PASS, XR session created; runner blocked client launch on fresh server-log/Zeus gate. Depth hypothesis NOT TESTED.
- `v2.3.4 SERVER NONBLOCK FIX` — renderer/depth/XR code unchanged from v2.3.3; only orchestration changed so server readiness is telemetry, not a client-launch gate. No RESULT recorded in the master handoff.

## FIRST ACTION IF RESUMED
1. STATE SYNC from `main`.
2. Recover/verify the exact `v2.3.4 SERVER NONBLOCK FIX` package/source identity from the preserved corpus before rebuilding anything.
3. Run v2.3.4 unchanged.
4. Collect `BF3VR_V234_DEPTH_TRANSPORT_RESULT_*.zip`.
5. Interpret gates in order. Do not mutate camera, warp, weapon or controllers during this run.

## DEPTH GATES
- G0 native x86 build
- G1 CameraEntity ACK
- G2 immutable center-frame / exact pose generation
- G3 full-resolution scene depth source selected
- G4 private typeless copy + typed SRV ready
- G5 conversion pipeline + typed shared carrier ready
- G6 `FIRST_DEPTH_TRANSPORT`
- G7 XR64 opens/caches valid depth generation
- G8 tether mapping valid
- G9 both XR eyes rendered from the same immutable frame
- G10 visible `TETHERDEPTH` marker/capture
- G11 clean `xrEndFrame`

Required markers include:
`DEPTH_PRIVATE_READY`, `DEPTH_CONVERT_PIPELINE_READY`, `DEPTH_SHARE_FORMAT_PROBE`, `DEPTH_CARRIER_SELECTED`, `FIRST_DEPTH_TRANSPORT`, `FIRST_IMMUTABLE_CENTER_FRAME`.

Expected visual captures:
`XR_####_TETHERDEPTH_L.bmp`, `XR_####_TETHERDEPTH_R.bmp`.

## DECISION TREE
- G3 FAIL -> identify the real main full-resolution scene DSV at the center frame.
- G4 FAIL -> fix private typeless copy / SRV interpretation.
- G5 FAIL -> use HRESULT + `CheckFormatSupport` to choose a carrier path.
- G6 FAIL while G5 PASS -> investigate conversion-pass execution/synchronization.
- G7 FAIL while G6 PASS -> investigate x86->XR64 shared handle / keyed mutex / open boundary.
- G7 PASS but visual result poor -> transport is proven; only then investigate depth semantics, reverse-Z/matrix convention, disocclusion, near geometry and viewmodel policy.

## AFTER DEPTH TRANSPORT
Only after transport is proven:
1. numeric/visual depth validation;
2. projection/depth semantics and warp quality;
3. disocclusion holes / near geometry;
4. weapon/viewmodel masking or separate camera policy;
5. controller/ballistics integration;
6. regression and installer work.

## HARD STOP RULES
Do not:
- return to alternating-eye-across-frames as final renderer;
- treat `+0x2A3020` as a full RenderView reentry;
- rediscover CameraEntity ownership;
- patch only View without dependent matrices;
- transfer renderer bytes from the Open Beta dedicated-server PDB;
- build a runtime hook when the target list is empty;
- restart TOTAL RECON as the primary path before closing depth transport;
- gate client launch on Zeus/server-log readiness;
- mix weapon/controller mutations into the depth experiment.
