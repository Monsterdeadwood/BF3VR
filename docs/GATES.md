# BF3VR — GATES

Updated: 2026-08-24 from the master handoff.

## PROJECT STATUS
**FROZEN / STOPPED.** No gate currently consumes research effort.

The purpose of this file is to preserve the exact gate ladder at freeze time so a resumed branch does not reopen already-solved foundations.

## CLOSED / PROVEN FOUNDATION
### G0 — BF3 pixels to OpenXR
**PROVEN.** x86 D3D11 -> x64 GPU transport -> OpenXR display already worked.

### G1 — Engine camera authority
**PROVEN.** CameraEntityData + TakeControl, body-follow and HMD 6DoF reached the actual BF3 camera.

### G2 — Two-eye OpenXR capability
**PROVEN capability.** Real two-eye projection layer and geometrically distinct eye imagery existed.

### G3 — Temporal coherence of alternating-eye renderer
**FAILED as final architecture.** Adjacent L/R frames carried different simulation/HMD pose sequences. AER remains proof only.

### G4 — Full RenderView reentry at `+0x2A3020`
**FALSIFIED.** Output looked like stretched/internal subpass rendering, not a complete second world render.

## LAST ACTIVE DEPTH-TRANSPORT LADDER
### D0 — Build / preflight
v2.3.3 reached PASS for preflight, x86 and XR64 build.

### D1 — CameraEntity ACK
Must retain proven center/body camera control.

### D2 — Immutable center frame
One exact producer generation must own color, depth, camera/projection metadata and depth semantic together.

### D3 — Full-resolution scene depth source
Identify/select the main scene DSV for the immutable center frame.

### D4 — Private typeless copy + typed SRV
Source `R24G8_TYPELESS` -> private non-shared typeless resource -> `R24_UNORM_X8_TYPELESS` SRV.

### D5 — GPU conversion + typed shared carrier
Probe carriers:
1. R32_FLOAT
2. R16_UNORM
3. R16_FLOAT
4. R8G8B8A8_UNORM

Latch `LINEAR_Z` for float carriers or `RAW_ZN` for UNORM fallback with the same frame generation.

### D6 — FIRST_DEPTH_TRANSPORT
Converted depth reaches the shared producer boundary.

### D7 — XR64 valid depth generation
x64 side opens/caches the matching depth generation through the shared handle/keyed-mutex path.

### D8 — Tether mapping
Depth and immutable color/camera package remain generation-coherent.

### D9 — Both XR eyes from same immutable frame
No alternating game frames.

### D10 — Visible TETHERDEPTH proof
Expected L/R diagnostic captures and marker.

### D11 — Clean xrEndFrame
Transport chain completes without breaking OpenXR frame submission.

## CURRENT GATE
**NONE while frozen.**

## EXACT RESUME GATE
Run verified `v2.3.4 SERVER NONBLOCK FIX` unchanged and inspect **D3-D7 first**.

Do not move to warp quality, weapon/viewmodel, controllers or native-stereo archaeology until the depth-transport verdict is known.
