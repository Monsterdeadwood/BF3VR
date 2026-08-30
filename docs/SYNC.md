# BF3VR — STATE SYNC

Snapshot reconciled: **2026-08-30 — R1 narrowed to physical eye-origin seam.**

Canonical project line: **R1 native-engine stereo / OpenXR optics graft.**

Primary convergence notes:
- `research/HDR_R1_RECONCILIATION_20260829.md`
- `research/R1_PHYSICAL_EYE_ORIGIN_RECONCILIATION_20260830.md`

## PROJECT STATUS

**ACTIVE — COLD physical eye-origin ownership closure.**

No new intrusive LIVE is authorized.

## FROZEN BASELINE

`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`

PROVEN:
- Frostbite executes application-side native LEFT and RIGHT epochs inside one Present when both native stereo gates are open;
- stable major order is LEFT -> RIGHT;
- this is Frostbite/application fan-out, not proof of NVIDIA hidden driver-generated second-eye rendering.

Do not reopen the scheduler unless this exact baseline is independently falsified.

## COMPLETE NATIVE EYE OUTPUT — PROVEN

`BF3VR_NATIVE_HDR_SNAPSHOT_RESULT_20260828_181930.zip`

PROVEN:
- complete lit-world FP16 HDR checkpoints exist for both native eye epochs;
- one logical D3D11 resource may be serially reused for LEFT then RIGHT;
- persistent `TextureLeft` / `TextureRight` objects are not required;
- ordinary adjacent-Present camera motion does not explain the same-Present L/R difference.

## LEGACY NATIVE OPTICS — NARROWLY CLOSED

Executed rigid-shift evidence:
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260827_220350.zip`;
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260828_012009.zip`.

The 012009 run produced five normal/G-buffer same-Present L/R pairs with horizontal translation 40.25–40.91 px, mean about 40.58 px, sigma about 0.21 px. The runtime legacy settings predict `2560 * 0.032 * 0.50 = 40.96 px`.

P7798 likewise measured approximately 39–41 px across very different scene depths with low residual after one global translation.

Accepted classification:

```text
NATIVE PER-EYE RASTER/PROJECTION DIVERGENCE = PROVEN
LEGACY S/C OPTICS QUEST-CORRECT 1/Z         = NOT_ACCEPTED
PHYSICAL EYE-ORIGIN OWNERSHIP               = UNKNOWN
```

This is already visible at a normal/G-buffer stage, so the nearly rigid offset is not merely a late compositor shift.

## RETAIL NATIVE VIEW CONSTRUCTION — STRONG COLD CLOSURE

Preserved exact-retail/VU Bloodhound result:
`BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260818_033428.zip`.

Strong target structural evidence:
- setupViews-like native fan-out constructs two approximately 0x1100-byte `WorldViewDesc` records;
- each contains a RenderView-like record;
- opposite `stereoSeparation` values and shared convergence are written for the native eyes;
- a small projection-builder-like function consumes this legacy S/C state.

Exact Open Beta PDB symbol transfer is **not** claimed.

Independent target structural anchor:
- retail root analysis calls `0x006C3A90` on its RenderView-like object before consuming canonical projection/view-at-origin/view-projection matrix regions;
- public BF3 reverse-SDK independently maps `0x006C3A90` to `RenderView::updateMatrices`.

Therefore the broad question "does native fan-out own distinct per-eye RenderView/projection state before downstream rendering?" is closed strongly enough for R1.

## PHYSICAL EYE ORIGIN — FIRST UNKNOWN EDGE

Open Beta PDB exposes semantic candidate:

```text
fb::RenderView::setTransform(LinearTransform const&)
beta RVA 0x0033C240
length 228
```

But current preserved corpus does **not** provide a direct `setupViews -> RenderView::setTransform` xref/caller, and the beta RVA must not be transferred to retail/VU.

Therefore do not claim either:
- native BF3 already translates LEFT/RIGHT eye origins physically; or
- native BF3 definitely leaves both RenderView transforms identical.

Both remain unproven until the exact retail/VU writer/caller is closed.

## OWNERSHIP LAW

```text
CENTER_CAMERA = BODY * HMD_CENTER
```

HMD center pose is applied exactly once.

There must also be **ONE AND ONLY ONE OWNER OF PHYSICAL EYE BASELINE**.

Allowed final forms are either:
1. native physical eye translation is measured and replaced/calibrated by XR eye poses; or
2. native physical translation is absent/neutralized and XR eye poses own `+/-IPD/2` completely.

Never add XR eye translation blindly on top of unknown native physical translation.

## CURRENT R1 ARCHITECTURE

```text
ONE XrView pair / tracking generation
            |
            v
CameraEntity center = BODY * HMD_CENTER
            |
            v
GameRenderViewParams
            |
        native setupViews
          /          \
         v            v
 WorldViewDesc L   WorldViewDesc R
 RenderView L      RenderView R
 legacy S/C        legacy S/C
         \            /
          v          v
       PHYSICAL EYE-ORIGIN OWNER   <-- CURRENT FIRST UNKNOWN
            |
   exact XR asymmetric projection
            |
 RenderView::updateMatrices-like
            |
      createViewStates
            |
 current/previous shader view state
            |
 deferred / lighting / effects
            |
 proven FP16 HDR LEFT / RIGHT
            |
          OpenXR
```

## CURRENT GATE

**COLD close exact retail/VU physical eye-origin actuator after native eye fan-out and before dependent matrix/view-state derivation**

`CLAIM_ID = BF3-R1-PHYSICAL-EYE-ORIGIN-SEAM`

Only remaining first-order COLD questions:
1. exact retail/VU physical eye-origin transform writer/actuator and its caller;
2. whether native LEFT/RIGHT transforms themselves differ, or current proven divergence is projection-only;
3. exact OpenXR asymmetric-frustum graft point: semantic field such as `viewportOffset` versus projection-product replacement before dependent matrix derivation;
4. current/previous temporal propagation into `ViewState` so current XR optics and history never use different optical systems.

## TEMPORAL RULE

Public/reverse layout strongly supports:

```text
GameRenderViewParams
+0x000 current view
+0x480 previous view
+0x900 secondary streaming view
```

PDB also exposes `WorldRenderer::createViewStates(...)` and `ShaderRenderContext::setView(...)` view-state compilation boundaries.

Exact meaning of the three RenderView arguments to `ShaderRenderContext::setView` remains UNKNOWN. Do not guess their roles or patch downstream constant buffers independently.

## FALSIFIED / CLOSED

Keep closed:
- adjacent-frame AER as final stereo;
- center-depth reprojection as final normal VR renderer;
- `+0x2A3020` as full RenderView re-entry owner;
- searching for persistent separate L/R textures as a requirement;
- generic RTV ranking as the eye-source problem;
- NVIDIA driver auto-stereo as explanation of Two-Key application-side work;
- broad downstream matrix/CB surgery before semantic view ownership;
- legacy S/C projection divergence as sufficient proof of Quest physical IPD.

## LIVE LAW

No LIVE now. The current first missing edge remains COLD.

Only after exact physical eye-origin ownership and required dependent-state closure are cold-proven may one causal LIVE be considered. That future LIVE must mutate one thing only: physical per-eye eye-origin ownership at the exact native semantic seam, while preserving scheduler, HMD center ownership, HDR eye checkpoint, weapon/aim and OpenXR transport ancestry.
