# BF3VR — ROADMAP

Updated: 2026-08-24 from the full master handoff.

## PROJECT STATUS
**FROZEN / STOPPED.** No active roadmap step is authorized until BF3VR is explicitly resumed.

## WHAT IS ALREADY BEHIND US
Do not spend a new branch re-solving these foundations:
- BF3 x86 D3D11 output can reach x64/OpenXR;
- CameraEntityData/TakeControl controls the actual engine camera;
- body-follow + HMD 6DoF works;
- true two-eye OpenXR projection capability exists;
- main 352-byte camera packet and downstream inverse-VP families were mapped;
- alternating-eye-across-game-frames is not a coherent final renderer;
- `+0x2A3020` is not a full second RenderView.

## EXACT RESUME ROADMAP
### R0 — Recover evidence before code
1. STATE SYNC `main`.
2. Read `docs/SYNC.md`, `STATE.md`, `NEXT.md`, `PROVEN.md`, `FALSIFIED.md` and `research/RESULT_INDEX.md`.
3. Search preserved archives for any post-handoff v2.3.4 RESULT before rebuilding.
4. Verify the exact package/source identity of `v2.3.4 SERVER NONBLOCK FIX`.

### R1 — Run the frozen depth experiment unchanged
Run v2.3.4 and classify D3-D7:
- fullres depth source
- private typeless copy/SRV
- typed carrier
- first depth transport
- XR64 cached matching generation

No camera/weapon/controller mutation in this run.

### R2 — Close depth semantics
Only if transport reaches D7:
- numeric depth distribution
- raw Z vs linear Z
- reverse-Z / projection convention
- same-frame color/depth/camera identity

### R3 — Same-frame stereo synthesis quality
Once depth semantics are proven:
- LEFT/RIGHT synthesis from one immutable center frame
- disocclusion holes
- near geometry
- transparent/particle limitations
- head-translation limits

### R4 — Weapon / viewmodel policy
World and viewmodel projection families are separate. Find/verify the final visible weapon owner or masking policy without disturbing world stereo.

### R5 — Controller / ballistics
Use retained `AimDir` / `UseExternalAimDir` candidate path and right-controller transport only after renderer/depth is green. Prove final projectile direction separately.

### R6 — Stability / regression
- map/load transitions
- shadows/deferred effects
- sky
- frame pacing
- OpenXR submit stability
- restore/uninstall path

### R7 — Release candidate / installer
Only after a protected reproducible runtime baseline exists.

## CURRENT GATE
**NONE while frozen.**

Exact next gate on resume: **v2.3.4 typed depth transport**.
