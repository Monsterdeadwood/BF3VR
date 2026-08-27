# BF3VR — GATES

Updated: 2026-08-27 after direct recovery/classification of FULL-VR V42/V43/V431.

## PROJECT STATUS
**ACTIVE — COLD RESULT RECOVERY.**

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

### G5 — Native stereo requires both gates
**PROVEN in Two-Key controls.** Engine stereo alone produced zero native L/R eye switches and ~1x render work. Engine stereo plus forced NvAPI `IsActivated=true` produced L/R=4079/4079, 7750 opposite-eye same-Present transitions and ~2x render-work metrics.

### G6 — Native same-Present scheduler
**PROVEN causal scheduler fact.** Exact L/R image-resource ownership is still a separate question.

### G7 — Center-frame + depth OpenXR integration
**PROVEN plumbing in V42/V431.** Camera, depth, center-frame publication, OpenXR two-eye reprojection, controller pose/actions and engine aim can run together.

### G8 — Single-center depth warp as final normal VR
**FALSIFIED by V431 eye captures/postmortem.** Foreground/disocclusion tearing is fundamental because hidden second-eye geometry is absent.

### G9 — V431 weapon-offset readback as physical Touch placement
**FALSIFIED interpretation.** Stable write/readback is not physical controller-owned visible weapon placement.

## CURRENT COLD GATES
### C0 — V50 result payload recovery
Artifact inventory: `BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip`.

PASS: actual `FULLVR_STATUS`, native/XR logs and eye captures establish what v5 rendered/submitted and whether real geometry stereo/physical hand ownership worked.
FAIL: payload remains unavailable or shows fallback/infrastructure-only behavior.

### C1 — Post-Two-Key native eye/output/ABI recovery
Existing executed lineage:
- `BF3VR_NATIVE_EYE_BOUNDARY_RESULT_20260818_031311`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_034635.zip`
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260818_040514.zip`
- `BF3VR_NATIVE_EYE_PAIR_CAPTURE_v0.3.1_PATCH_WINDOWS_SAFE`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_133837.zip`

PASS: existing results identify stable image-bearing L/R resources, caller/owner provenance, same-Present/same-generation pairing and a reusable bridge boundary.
FAIL: existing results are scientifically insufficient after actual content review.

### C2 — late v1.24 verdict/capture recovery
Existing results:
- TRUE_STEREO_SHADOW_SAFE 20260817_164231
- INVVP_CLOSURE 20260817_172925
- CAUSAL_FORCE 20260817_183956

PASS: recover exact projection/deferred/shadow facts already established.
FAIL: result contents leave specific unresolved facts.

## FUTURE LIVE GATES — BLOCKED UNTIL C0-C2 CLOSE
Only after cold saturation may a new LIVE define:
1. one remaining PRIMARY FACT;
2. exact retail runtime identity;
3. PASS/FAIL observables;
4. protected baselines;
5. one mutation with passive secondary harvest.

## FALLBACK
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip` remains preserved technology only. It is not the current primary gate.

## CURRENT GATE
**C0/C1/C2 — RECOVER EXISTING V50 + NATIVE-EYE/OUTPUT/ABI + LATE v1.24 RESULTS. NO NEW LIVE YET.**
