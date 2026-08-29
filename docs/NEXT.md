# BF3VR — NEXT

Updated: **2026-08-29 after HDR-eye result reconciliation.**

Canonical state: `docs/SYNC.md`.
Reconciliation evidence: `research/HDR_R1_RECONCILIATION_20260829.md`.

## STATUS

**ACTIVE — COLD R1 OPTICS-SEAM CLOSURE.**

No new LIVE is authorized.

## WHAT IS ALREADY CLOSED

Do not spend the next iteration asking these again:

- Does Frostbite execute native LEFT/RIGHT work in one Present? **YES, PROVEN.**
- Are stable major eye boundaries observable? **YES.**
- Is a complete image-bearing world checkpoint known? **YES.**
- Do we need persistent separate `TextureLeft` and `TextureRight` objects? **NO.**
- Can one logical resource contain sequential LEFT/RIGHT eye images? **YES.**
- Is `strongest compatible RGBA8` a reliable final-eye selector? **NO, FALSIFIED.**
- Can BF3 pixels reach x64/OpenXR/Quest? **YES, historical transport is proven.**

Highest image milestone:
`BF3VR_NATIVE_HDR_SNAPSHOT_RESULT_20260828_181930.zip`.

It proves complete same-Present FP16 HDR world checkpoints for LEFT and RIGHT from a serially reused logical resource.

## IMPORTANT DEMOTION

Do not inherit the older shorthand:

```text
DEPTH-DEPENDENT BINOCULARITY = PROVEN
```

The recovered quantitative evidence proves distinct same-Present HDR eyes and rejects temporal motion as the explanation, but does not currently provide the explicit depth-binned/causal proof required to certify Quest-correct physical 1/Z binocular geometry.

Current:

```text
HDR L/R WORLD IMAGES          = PROVEN
TEMPORAL ALIAS                = FALSIFIED
PHYSICAL 1/Z BINOCULARITY     = NOT_PROVEN
QUEST PHYSICAL IPD/FOV        = UNKNOWN
```

## SINGLE CURRENT COLD QUESTION

**Where does Frostbite native stereo first own an exact semantic LEFT/RIGHT view object before dependent matrices/view states are derived, and which fields compile physical eye origin + projection?**

Target chain:

```text
XrView pair / tracking generation
        |
        v
CameraEntity center = BODY * HMD_CENTER
        |
        v
GameRenderViewParams
        |
     setupViews
        |
        v
per-eye WorldViewDesc / RenderView       <-- FIND EXACT RETAIL/VU OWNER HERE
        |
        v
buildProjectionMatrix / updateMatrices
        |
        v
createViewStates
        |
        v
deferred / lighting / effects
        |
        v
proven FP16 HDR LEFT / RIGHT
```

### COLD facts to close

1. exact runtime owner/object for LEFT and RIGHT before `updateMatrices/createViewStates`;
2. how active native eye identity maps to that object;
3. physical eye-origin translation field/path;
4. projection/FOV or projection-center compilation path;
5. semantics of candidate `viewportOffset` / `stereoSeparation` / `stereoConvergence` fields on the exact retail/VU object;
6. which View/PV/inverse/history state is derived downstream automatically;
7. whether one latched XR tracking generation can feed both native eye objects without applying HMD rotation twice.

Beta/PDB/reverse-SDK evidence may supply names/layout candidates. It cannot promote a retail field or ABI by analogy.

## REUSE PRIORITY

Use existing evidence in this order:

```text
exact Aug-28 HDR/output results
    -> existing retail camera/deferred maps
    -> late v1.24 eye-origin/dependent-matrix source as donor
    -> Frostbite beta/PDB/reverse-SDK semantic names
```

Do not restart generic output capture, renderer ownership archaeology, V50 recovery or matrix-family enumeration unless the exact optics seam specifically requires one of them.

## FUTURE LIVE, ONLY IF COLD SATURATES

Do not authorize this yet. Once exact per-eye seam ownership is proven, the smallest useful causal experiment would be one mutation only:

```text
physical +/-IPD/2 eye-origin translation
+
mathematically required dependent camera-state recomputation
```

Do not simultaneously change native scheduler, HMD rotation, legacy projection/convergence, OpenXR transport, weapon or aim.

Required future five-line shape:

MISSING FACT: whether physical per-eye origin at the exact native eye seam produces depth-dependent binocular disparity in the proven HDR L/R outputs.
WHY NOT COLD: only raster output can prove the resulting 1/Z disparity after the exact mutation seam is cold-proven.
PASS: same-Present HDR pair remains valid and near-world disparity becomes significantly larger than far-world disparity with correct sign and low vertical residual.
FAIL: disparity remains effectively rigid/constant, sign/eye ownership is wrong, or native scheduler/HDR checkpoint regresses.
BASELINE MUST HOLD: Two-Key same-Present scheduler, CameraEntity HMD-center exactly once, complete FP16 HDR L/R checkpoint, no AER, no weapon/aim mutation, no unrelated OpenXR rewrite.

Until the COLD seam is closed, **do not execute this LIVE**.

## STOP

Do not create:
- another generic native-eye output probe;
- another RTV ranking heuristic;
- another render-owner ABI census;
- another AER variant;
- another center-depth compositor;
- a second HMD application;
- a fresh XR viewer/transport stack when proven ancestry can be reused.