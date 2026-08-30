# BF3VR — NEXT

Updated: **2026-08-30 — R1 physical eye-origin seam.**

Canonical state: `docs/SYNC.md`.
Current claim: `BF3-R1-PHYSICAL-EYE-ORIGIN-SEAM`.

## STATUS

**ACTIVE — COLD. NO LIVE AUTHORIZED.**

## DO NOT REOPEN

Already sufficiently closed for current R1:
- same-Present native LEFT/RIGHT scheduler;
- stable LEFT -> RIGHT major epochs;
- complete image-bearing FP16 HDR world checkpoint for both eyes;
- serial reuse of one logical D3D11 resource across eye epochs;
- native per-eye legacy projection/raster divergence before late postprocess;
- approximately rigid legacy offset near 40.5 px in normal/G-buffer evidence;
- setupViews-like two-record per-eye construction with opposite legacy `stereoSeparation` and shared convergence;
- `0x006C3A90` as strong target structural `RenderView::updateMatrices` anchor.

Do not create another generic output probe, RTV selector, scheduler observer, matrix-family census or AER variant.

## SINGLE CURRENT COLD QUESTION

**Where is the exact retail/VU physical eye-origin transform writer/caller after native eye fan-out and before dependent matrix/view-state compilation?**

Target chain:

```text
ONE XrView pair
   -> CameraEntity center = BODY * HMD_CENTER
   -> native setupViews fan-out
   -> per-eye WorldViewDesc / RenderView
   -> PHYSICAL EYE-ORIGIN WRITER      <-- FIND EXACT RETAIL/VU EDGE
   -> exact XR asymmetric projection
   -> updateMatrices / createViewStates
   -> current + previous shader view state
   -> native deferred/effects
   -> proven FP16 HDR LEFT / RIGHT
```

## COLD FACTS STILL NEEDED

1. exact retail/VU transform writer/actuator and its caller;
2. whether native LEFT and RIGHT `RenderViewDesc.transform` differ physically before matrix derivation;
3. whether Quest asymmetric projection can be expressed through the exact semantic descriptor (`viewportOffset`/related state) or must replace the projection product before `updateMatrices` completes dependent state;
4. exact current/previous propagation into `ViewState` so temporal effects use the same XR optical model.

Open Beta PDB `RenderView::setTransform(LinearTransform const&)` is only a candidate name/actuator. Its beta RVA is nonportable and there is no recovered direct `setupViews -> setTransform` xref yet.

## OWNERSHIP INVARIANT

There must be exactly one physical eye-baseline owner.

Never do:

```text
unknown native eye translation
+
XR +/-IPD/2
```

until the native translation owner is proven or explicitly neutralized.

## FUTURE LIVE, NOT YET

Only after the exact writer/caller and dependent state are closed cold may a single causal experiment be considered.

MISSING FACT: whether assigning physical XR LEFT/RIGHT eye origins at the exact native semantic seam converts the proven legacy near-rigid disparity into depth-dependent binocular disparity.
WHY NOT COLD: only raster output after the exact mutation can prove causal 1/Z disparity; the mutation seam itself must be closed cold first.
PASS: same-Present HDR L/R remains valid, vertical residual remains low, and near-world disparity becomes materially larger than far-world disparity with correct sign.
FAIL: disparity stays effectively rigid, eye sign/ownership is wrong, or scheduler/HDR baseline regresses.
BASELINE MUST HOLD: `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`, CameraEntity HMD center exactly once, complete FP16 HDR L/R checkpoint, no AER, no weapon/aim mutation, no unrelated XR transport rewrite.

Until the COLD seam is closed, do not execute this LIVE.
