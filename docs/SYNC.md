# BF3VR — STATE SYNC

Snapshot reconciled: **2026-08-30 — R1 narrowed to Two-Key eye-camera bridge.**

Canonical project line: **R1 native-engine stereo / physical OpenXR eye graft.**

Primary convergence notes:
- `research/HDR_R1_RECONCILIATION_20260829.md`
- `research/R1_PHYSICAL_EYE_ORIGIN_RECONCILIATION_20260830.md`

## PROJECT STATUS

**ACTIVE — COLD Two-Key eye-epoch -> camera-packet ownership closure.**

No new intrusive LIVE is authorized.

## FROZEN BASELINE

`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`

PROVEN:
- Frostbite executes application-side native LEFT and RIGHT epochs inside one Present when both native stereo gates are open;
- stable major order is LEFT -> RIGHT;
- explicit native eye selection reaches `NvAPI_Stereo_SetActiveEye` for both eyes;
- this is Frostbite/application fan-out, not proof that the legacy optics already provide Quest-correct physical binocular geometry.

Do not reopen the scheduler unless this exact baseline is independently falsified.

## COMPLETE NATIVE EYE OUTPUT — PROVEN

`BF3VR_NATIVE_HDR_SNAPSHOT_RESULT_20260828_181930.zip`

PROVEN:
- complete lit-world FP16 HDR checkpoints exist for both native eye epochs;
- one logical D3D11 resource may be serially reused for LEFT then RIGHT;
- persistent `TextureLeft` / `TextureRight` objects are not required;
- ordinary adjacent-Present camera motion does not explain the same-Present L/R difference.

## LEGACY OPTICS DO NOT PROVIDE FULL PHYSICAL GEOMETRY — FALSIFIED

Executed evidence:
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260827_220350.zip`;
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260828_012009.zip`.

The 012009 normal/G-buffer run produced five same-Present L/R pairs with horizontal translations 40.25–40.91 px, mean about 40.58 px, sigma about 0.21 px. Legacy runtime settings predict:

```text
2560 * 0.032 * 0.50 = 40.96 px
```

P7798 measured approximately 39–41 px across substantially different scene depths. After removing one global horizontal translation, most world-feature residuals are sub-pixel.

A physical eye-origin baseline should contribute approximately depth-dependent disparity:

```text
d_physical(Z) ~ f * IPD / Z
```

The recovered world output instead behaves approximately as:

```text
d_native(Z) ~ constant ~40.5 px
```

Therefore:

```text
NATIVE PER-EYE RASTER/PROJECTION DIVERGENCE = PROVEN
TWOKEY + LEGACY S/C FULL PHYSICAL 1/Z       = FALSIFIED
EFFECTIVE QUEST PHYSICAL EYE BASELINE       = MISSING FROM PROVEN OUTPUT
```

This is functional/raster evidence. It is **not** byte-level proof that LEFT and RIGHT `RenderViewDesc.transform` are identical. A small, cancelled, overwritten or otherwise ineffective native transform-side difference remains possible.

## RETAIL NATIVE VIEW CONSTRUCTION — STRONG COLD CLOSURE

Preserved exact-retail/VU Bloodhound result:
`BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260818_033428.zip`.

Strong target structural evidence:
- setupViews-like native fan-out constructs two approximately 0x1100-byte `WorldViewDesc` records;
- each contains current/previous RenderView-like state;
- opposite `stereoSeparation` values and shared convergence are written for the native eyes;
- a small projection-builder-like function consumes this legacy S/C state.

Exact Open Beta PDB symbol transfer is **not** claimed.

Independent target structural anchor:
- retail root analysis calls `0x006C3A90` on its RenderView-like object before consuming canonical projection/view-at-origin/view-projection matrix regions;
- public BF3 reverse-SDK independently maps `0x006C3A90` to `RenderView::updateMatrices`.

Preserved exact-retail/VU current/previous storage:

```text
WorldViewDesc source, size 0x1100
    +0x030  current RenderView      (0x480)
    +0x4B0  previous RenderView     (0x480)
    +0x930  secondary/streaming candidate

copy 0x1100 -> WorldRenderer root +0x10

Root:
    +0x040  current RenderView
    +0x4C0  previous RenderView
```

## PHYSICAL EYE MUTATION — EXISTING ANCESTOR SOURCE

Preserved source lineage in `BF3VR_MASTER_HANDOFF_FULL_20260816.md` contains an already-written `V15ApplyEyePatch` family for the proven 0x160 camera packet.

Packet semantic bundle:

```text
+0x30  View
+0x70  Projection
+0xB0  ViewProjection
+0xF0  sky ViewProjection
+0x140 cameraPos
```

Physical eye translation is already implemented as:

```text
eyeShift = 0.5 * ipdM * stereoScale * eyeSign
cameraEye = cameraCenter + headOrientedLeft * eyeShift
```

with dependent recomputation of View translation, cameraPos, VP, skyVP and in later lineage analytic InvVP.

The v1.23 architecture explicitly treats CameraEntity as already containing center HMD 6DoF and applies only eye translation plus eye projection. HMD rotation must not be applied a second time.

Therefore the physical-IPD mathematics and packet mutation bundle are not the current unknown.

## OLD AER OWNERSHIP BUG — CLOSED BY SOURCE

The old lineage latched:

```text
g_v15FrameEye = g_v15RenderEye
```

once per Present/frame.

That is compatible with adjacent-frame AER but incompatible with Two-Key same-Present epochs:

```text
Present N: LEFT ... RIGHT ...
```

Required ownership law:

```text
CENTER_POSE   = latched once per Present / XR pair generation
EYE_ID        = changes per native eye epoch
HMD_CENTER    = applied once
PHYSICAL_IPD  = per eye
PROJECTION    = per eye

POSE_LATCH != EYE_LATCH
```

## TWO-KEY ACTIVE-EYE CONTROL — PROVEN, CAMERA BRIDGE UNKNOWN

The preserved NVAPI handle-emulator source records:

```text
RIGHT = 1
LEFT  = 2
MONO  = 3
```

and on fake-handle `NvAPI_Stereo_SetActiveEye` writes the current selection to:

```text
gFakeStereo.activeEye
```

Repeated LEFT and RIGHT selections are proven by the scheduler result.

The known physical-eye camera packet path is:

```text
Map return   ~ vu.exe+0x2A2143
Unmap return ~ vu.exe+0x2A2240
slot         = 2
bytes        = 0x160
```

Historical v1.14 observation counted `targetWrites = 44959`, so this is frequent render-pass machinery.

What is **not** yet proven is exact ordering/ownership:

```text
SetActiveEye LEFT
    -> accepted full-res 0x160 camera write @ +0x2A2240
    -> LEFT native major draws

SetActiveEye RIGHT
    -> accepted full-res 0x160 camera write @ +0x2A2240
    -> RIGHT native major draws
```

Do not assume `gFakeStereo.activeEye` is valid for a given camera write until this bridge is closed.

## CURRENT R1 ARCHITECTURE

```text
ONE XrView pair / center pose generation
            |
            v
CameraEntity center = BODY * HMD_CENTER
            |
            v
native Two-Key scheduler
            |
      SetActiveEye L/R
            |
            v
   EYE -> CAMERA BRIDGE        <-- CURRENT FIRST UNKNOWN
            |
accepted full-res 0x160 camera packet
            |
IPD-only eye-origin mutation
(View + cameraPos + VP + skyVP + InvVP closure)
            |
legacy projection kept unchanged for first causal geometry test
            |
proven native deferred / HDR L/R
            |
          OpenXR
```

## CURRENT GATE

**COLD close SetActiveEye LEFT/RIGHT to accepted 0x160 camera packet ordering inside native major eye epochs before any IPD mutation**

`CLAIM_ID = BF3-R1-TWOKEY-EYE-CAMERA-BRIDGE`

First-order COLD question:

> Does each native `NvAPI_Stereo_SetActiveEye` LEFT/RIGHT transition dominate one or more accepted full-resolution `0x160` camera writes at `vu.exe+0x2A2240` before the corresponding native major draw epoch, without cross-eye contamination?

Secondary COLD harvest, useful but no longer the primary gate:
- recover exact retail/VU native transform writer/caller for neutralization/double-IPD provenance;
- close final current/previous `ViewState` propagation before production integration;
- locate final exact OpenXR asymmetric-projection graft after physical geometry is causally proven.

## FIRST CAUSAL GEOMETRY TEST — DEFINED, NOT AUTHORIZED YET

Once the eye-camera bridge is closed, the first causal mutation must change **one physical variable only**:

```text
+/- IPD/2 VIEW ORIGIN
```

Use current native eye state. Preserve:
- native scheduler;
- legacy native projection for this first test;
- CameraEntity HMD center;
- weapon/aim;
- OpenXR transport;
- full-resolution/shadow-safe gate.

Dependent writes are mathematical closure of the one camera-origin mutation, not extra hypotheses:

```text
View
cameraPos
ViewProjection
sky ViewProjection
inverse ViewProjection when consumed
```

PASS signature:

```text
near-world disparity materially > far-world disparity
```

and the observed model should gain a physical term approximately:

```text
d(Z) = C_legacy + f * B / Z
```

FAIL:
- disparity remains effectively rigid;
- accepted camera packets never observe opposite native eye states;
- eye sign/epoch ownership is inconsistent;
- Two-Key/HDR baseline regresses.

Only after causal physical geometry is proven should legacy S/C optical offset be neutralized/replaced and exact OpenXR asymmetric FOV become the production projection owner.

## TEMPORAL RULE

A future production XR graft must preserve current/previous same-eye optics coherently:

```text
CURRENT_LEFT  <- current LEFT semantics
CURRENT_RIGHT <- current RIGHT semantics
PREV_LEFT     <- previous LEFT semantics
PREV_RIGHT    <- previous RIGHT semantics
```

Do not mutate current-eye optics while leaving previous-same-eye state in a different optical system.

## FALSIFIED / CLOSED

Keep closed:
- adjacent-frame AER as final stereo;
- center-depth reprojection as final normal VR renderer;
- `+0x2A3020` as full RenderView re-entry owner;
- persistent separate L/R textures as a requirement;
- generic RTV ranking as the eye-source problem;
- NVIDIA hidden driver auto-stereo as explanation of Two-Key application-side work;
- Two-Key scheduler plus legacy S/C as sufficient proof of full physical binocular geometry;
- broad downstream CB/matrix surgery before eye ownership;
- old frame-level eye latch for a same-Present native scheduler.

## LIVE LAW

No LIVE now. The eye-camera ordering bridge remains COLD.

Recovery of the exact native transform writer remains valuable secondary evidence but is no longer a prerequisite to recognizing that the executed native output lacks the required physical 1/Z term.
