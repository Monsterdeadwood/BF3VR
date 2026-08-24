# BF3VR — GATES

Updated: 2026-08-24 after importing post-handoff evidence through 2026-08-18.

## PROJECT STATUS
**ACTIVE — COLD/PASSIVE RESUME.**

## CLOSED / PROVEN FOUNDATION
### G0 — BF3 pixels to OpenXR
**PROVEN.** x86 D3D11 -> x64 GPU transport -> OpenXR display works.

### G1 — Engine camera authority
**PROVEN.** CameraEntityData + TakeControl, body-follow and HMD 6DoF reached the actual BF3 camera.

### G2 — Two-eye OpenXR capability
**PROVEN capability.** Real two-eye projection layer and distinct eye imagery can reach OpenXR.

### G3 — Alternating-eye-across-game-frames final architecture
**FALSIFIED.** AER eyes can belong to different game/HMD moments.

### G4 — Full RenderView reentry at `+0x2A3020`
**FALSIFIED.** Internal/subpass-like output, not a complete second world render.

### G5 — Native stereo requires more than Frostbite `stereoEnable`
**PROVEN in Two-Key controls.** Phase B wrote `stereoEnable=true` but produced zero L/R eye switches and approximately control-level render work.

### G6 — Two-Key native same-Present scheduler
**PROVEN STRONG CANDIDATE.** Phase C combined `stereoEnable=true` with forced NvAPI `IsActivated=true` and produced:
- 4079 LEFT eye states
- 4079 RIGHT eye states
- 7750 opposite-eye transitions inside the same Present intervals
- ~2x draws/present
- ~2x depth clears/present
- ~1.99x full-size RT binds/present.

This proves native same-Present eye scheduling behavior. Exact final L/R image resources remain to be proven.

## CURRENT GATE — NATIVE EYE BOUNDARY PROVENANCE
### N0 — Exhaust preserved evidence
**ACTIVE NOW.** Mine Aug 16-18 Autopsy/Native-Stereo/Two-Key results for existing caller and RT/resource provenance.

PASS: existing files already identify stable native L/R image resources and caller chains.
FAIL: preserved corpus confirms scheduler behavior but contains no sufficient resource ownership proof.

### N1 — Exact SetActiveEye / EYE_BOUNDARY caller provenance
Required only if N0 does not close it.

PASS: stable caller/stack landmarks identify native L/R boundary transitions.

### N2 — Exact render-target/resource identity
For each L/R boundary establish:
- RTV/texture identity
- dimensions/format/samples
- full-size/main-view classification
- draw interval ownership.

PASS: reproducible image-bearing LEFT and RIGHT resource identities exist.

### N3 — Same simulation / center-pose generation
Correlate the two native eye intervals with one simulation/render generation and one center camera/HMD pose.

PASS: no AER-style temporal mismatch.

### N4 — Native L/R -> existing OpenXR bridge
Copy exact native LEFT and RIGHT outputs into the already-proven x86->x64 shared-GPU/OpenXR transport.

PASS:
- native L -> XR L
- native R -> XR R
- same generation
- stable geometric stereo
- clean settings restore / sane monitor output.

### N5 — VR integration cleanup
Only after N4:
- CameraEntity HMD/body authority
- Quest eye projection mapping if required
- deferred/shadow stability
- weapon/viewmodel
- controller/ballistics
- regression/installer.

## FALLBACK GATE — DEPTH REPROJECTION
The v2.3.4 typed-depth path is preserved but **inactive** while native stereo remains viable.

Reopen depth only if native L/R resource capture is falsified, unusable, or demonstrably more expensive than the fallback.

## CURRENT GATE
**N0/N1 — NATIVE EYE BOUNDARY PROVENANCE.**
