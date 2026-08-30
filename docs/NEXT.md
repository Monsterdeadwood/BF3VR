# BF3VR — NEXT

Updated: **2026-08-30 — R1 Two-Key eye-camera bridge.**

Canonical state: `docs/SYNC.md`.
Current claim: `BF3-R1-TWOKEY-EYE-CAMERA-BRIDGE`.

## STATUS

**ACTIVE — COLD. NO LIVE AUTHORIZED.**

## DO NOT REOPEN

Already sufficiently closed for current R1:
- same-Present native LEFT/RIGHT scheduler;
- explicit repeated `NvAPI_Stereo_SetActiveEye` RIGHT/LEFT control path;
- stable LEFT -> RIGHT major epochs;
- complete image-bearing FP16 HDR world checkpoint for both eyes;
- native per-eye legacy raster/projection divergence;
- normal/G-buffer world disparity remaining approximately one ~40.5 px translation across substantially different depths;
- Two-Key + legacy S/C as full Quest-correct physical 1/Z geometry = **FALSIFIED**;
- setupViews-like per-eye WorldViewDesc/RenderView construction and legacy S/C projection path;
- `0x006C3A90` strong target structural `RenderView::updateMatrices` anchor;
- existing source implementation of physical `+/-IPD/2` camera translation and its dependent matrix closure.

Do not create another generic output probe, RTV selector, scheduler census, matrix-family census, AER variant or broad native-transform hunt.

## SINGLE CURRENT COLD QUESTION

**Does each `SetActiveEye` LEFT/RIGHT transition own an accepted full-resolution 0x160 camera write at `vu.exe+0x2A2240` inside the corresponding native eye epoch?**

Target ordering:

```text
SetActiveEye LEFT
    -> accepted 0x160 camera packet @ +0x2A2240
    -> LEFT major draws

SetActiveEye RIGHT
    -> accepted 0x160 camera packet @ +0x2A2240
    -> RIGHT major draws
```

Required negative guard:

```text
no cross-eye packet ownership
no stale frame-level eye latch
```

## WHY THIS IS NOW THE FIRST EDGE

Executed native output already falsifies the idea that legacy Two-Key scheduling alone supplies full physical binocular geometry: world disparity remains nearly rigid instead of acquiring the required `1/Z` depth term.

The physical mutation itself is already available in preserved source lineage:

```text
eyeShift = 0.5 * ipdM * scale * eyeSign
cameraEye = cameraCenter + headOrientedLeft * eyeShift
```

Known 0x160 packet closure:

```text
+0x30  View
+0x70  Projection
+0xB0  ViewProjection
+0xF0  sky ViewProjection
+0x140 cameraPos
```

The old implementation's real incompatibility with Two-Key is eye ownership: it latched `g_v15FrameEye` once per Present, while Two-Key changes native eye inside the Present.

## COLD WORK NOW

Try, in order:
1. recover any existing same-run event ordering that contains both `EMU_ACTIVE_EYE` and accepted `+0x2A2240` camera writes;
2. inspect preserved scheduler caller/callsite evidence around `NvAPI_Stereo_SetActiveEye` and the exact `Map/Unmap` camera packet path;
3. inspect existing `CODE_MAP_2A2143.bin` / `CODE_UNMAP_2A2240.bin` provenance or already-generated disassembly/callgraph if available;
4. use the existing read-only Bloodhound recovery lineage only as secondary harvest when it can contribute ordering/caller evidence.

Do not require byte-level proof that native LEFT/RIGHT `RenderViewDesc.transform` values are identical before closing this bridge. Exact native transform-writer recovery remains useful later for neutralization/double-IPD safety.

## OWNERSHIP INVARIANT

```text
CENTER_POSE latch once per Present / XrView pair
EYE_ID      changes per native eye epoch
HMD_CENTER  exactly once
PHYSICAL_IPD per eye

POSE_LATCH != EYE_LATCH
```

## FUTURE CAUSAL LIVE, NOT YET

Only after the eye-camera bridge is cold-closed may the first geometry mutation be considered.

MISSING FACT: whether applying only physical `+/-IPD/2` eye-origin translation at the accepted camera packet under the current native eye state converts the proven near-rigid world disparity into depth-dependent binocular disparity.
WHY NOT COLD: the bridge/order must be closed cold first; only rendered output after the one-variable camera-origin mutation can causally prove acquisition of the physical `1/Z` disparity term.
PASS: Two-Key/HDR baseline holds and near-world disparity becomes materially larger than far-world disparity with correct sign, approximately adding `f*B/Z` to the existing legacy fixed component.
FAIL: disparity remains effectively rigid, accepted camera packets do not observe opposite native eye states, eye ownership/sign is inconsistent, or the frozen scheduler/HDR baseline regresses.
BASELINE MUST HOLD: `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`, CameraEntity HMD center exactly once, complete FP16 HDR L/R checkpoint, native projection unchanged for this first test, no AER, no weapon/aim mutation, no unrelated OpenXR transport rewrite.

Until the ordering bridge is closed, do not execute this LIVE.
