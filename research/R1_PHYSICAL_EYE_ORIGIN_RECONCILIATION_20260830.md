RESEARCH_DOC_CLASS: CONVERGENCE
EVIDENCE_ID: BF3-EV-R1-PHYSICAL-ORIGIN-CONVERGENCE-20260830
CLAIM_ID: BF3-R1-TWOKEY-EYE-CAMERA-BRIDGE

# BF3VR R1 — PHYSICAL EYE-ORIGIN RECONCILIATION — 2026-08-30

Purpose: keep narrowing the existing R1 optics/geometry line from executed target evidence and preserved source lineage without changing runtime code or authorizing LIVE.

## Closed by recovered target evidence

1. The native Two-Key scheduler remains the causal same-Present LEFT/RIGHT baseline.
2. Complete FP16 HDR LEFT/RIGHT world checkpoints are proven.
3. Legacy native LEFT/RIGHT divergence is already present before late postprocessing. `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260828_012009.zip` produced five same-Present normal/G-buffer pairs with horizontal translations 40.25–40.91 px, mean about 40.58 px, sigma about 0.21 px. The observed width-domain offset closely matches the legacy runtime settings calculation `2560 * 0.032 * 0.50 = 40.96 px`.
4. The earlier P7798 pair measured approximately the same 39–41 px shift across very different scene depths, with low residual after one global translation.
5. Preserved exact-retail/VU Bloodhound analysis of `BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260818_033428.zip` identifies setupViews-like two-view construction with approximately 0x1100-byte WorldViewDesc records, opposite `stereoSeparation` values and shared convergence feeding per-eye projection construction. Exact PDB-to-retail symbol transfer is not claimed.
6. Independent public BF3 reverse-SDK layout maps `RenderView::updateMatrices` to `0x006C3A90`; preserved retail root analysis independently calls `0x006C3A90` on the RenderView-like object immediately before consuming canonical projection/view-at-origin/view-projection state.

## Current / previous storage topology

Preserved exact-retail/VU structural mapping:

```text
WorldViewDesc source record, size 0x1100
    +0x030  current RenderView      (0x480-byte block)
    +0x4B0  previous RenderView     (0x480-byte block)
    +0x930  secondary/streaming candidate

WorldRenderer root ingest:
    copy exact 0x1100 source record -> root +0x10

therefore:
    root +0x040  current RenderView
    root +0x4C0  previous RenderView
```

This remains strong target structural evidence that temporal semantic view state exists before downstream shader-state compilation.

## Executed functional falsification: scheduler optics are not full physical geometry

The normal/G-buffer evidence is stronger than the earlier broad wording "physical eye-origin ownership unknown".

A physical baseline should introduce a material inverse-depth component:

```text
d_physical(Z) ~ f * IPD / Z
```

Instead, the native same-Present world output remains close to one global horizontal translation around 40.5 px across substantially different depths. In the recovered P7798 analysis, after subtracting one common shift, most world-feature residuals are sub-pixel.

Therefore the following claim is now explicitly falsified:

```text
Two-Key native scheduler + legacy S/C optics
    == full Quest-correct physical binocular geometry
```

Accepted distinction:

```text
legacy eye-dependent raster/projection divergence = PROVEN
legacy screen-width-like offset                  = STRONG EXECUTED CLOSURE
full physical 1/Z binocular term                 = MISSING FROM PROVEN OUTPUT
```

This is a functional/raster verdict. It does **not** prove byte-level equality of LEFT/RIGHT `RenderViewDesc.transform` values. A transform-side difference may exist but be cancelled, overwritten, too small or otherwise ineffective.

## Preserved physical-IPD implementation already exists

`BF3VR_MASTER_HANDOFF_FULL_20260816.md` preserves the actual `V15ApplyEyePatch` source family.

Known 0x160 camera packet semantics:

```text
+0x30  View
+0x70  Projection
+0xB0  ViewProjection
+0xF0  sky ViewProjection
+0x140 cameraPos
```

The v1.23-style physical eye translation is already written:

```text
eyeSign  = LEFT ? +1 : -1
eyeShift = 0.5 * pose.ipdM * stereoScale * eyeSign
cameraEye = cameraCenter + headOrientedLeft * eyeShift
```

It then closes the one camera mutation mathematically by updating View translation, cameraPos, VP, skyVP and in later lineage analytic InvVP.

The source also states the correct head-ownership rule: CameraEntity already owns the center HMD 6DoF transform; the native patch must not apply HMD rotation/translation a second time.

Therefore the physical-IPD formula and packet mutation bundle are not unknown architecture anymore.

## Why the old implementation cannot be transplanted unchanged

The old AER lineage latched:

```text
g_v15FrameEye = g_v15RenderEye
```

once per Present/frame.

That is compatible with adjacent-frame AER:

```text
frame N   LEFT
frame N+1 RIGHT
```

but incompatible with the Two-Key native schedule, where LEFT and RIGHT occur inside one Present.

Required law:

```text
CENTER_POSE = one latch per Present / XrView pair generation
EYE_ID      = native eye epoch state
HMD_CENTER  = applied once
PHYSICAL_IPD= per eye

POSE_LATCH != EYE_LATCH
```

The old source therefore supplies the mathematics but not the correct same-Present ownership state machine.

## Explicit native eye control already exists

The preserved NVAPI handle-emulator source records the current native eye in `gFakeStereo.activeEye` from `NvAPI_Stereo_SetActiveEye`.

Observed enum in that source:

```text
RIGHT = 1
LEFT  = 2
MONO  = 3
```

Repeated both-eye selection is proven by the scheduler result.

This is a stronger semantic eye signal than the old frame-level AER eye latch.

## Known camera mutation seam

The existing physical-eye lineage already targets the frequent 0x160 slot-2 camera packet:

```text
Map return   ~ vu.exe+0x2A2143
Unmap return ~ vu.exe+0x2A2240
CB bytes     = 0x160
slot         = 2
```

Historical v1.14 evidence counted:

```text
targetWrites = 44959
```

and preserves 512-byte code dumps around both Map/Unmap return sites.

The packet is therefore a concrete, previously executed camera-mutation seam, not a new speculative CB family.

## Current first missing edge: Two-Key eye -> camera ordering bridge

What remains unproven is the exact causal ordering:

```text
SetActiveEye LEFT
    -> accepted full-resolution 0x160 camera write @ +0x2A2240
    -> LEFT native major draws

SetActiveEye RIGHT
    -> accepted full-resolution 0x160 camera write @ +0x2A2240
    -> RIGHT native major draws
```

Existing logs independently prove the active-eye schedule and the camera packet, but no recovered same-run trace closes their ordering. Bloodhound dynamic ABI correlation did not close Camera CB samples.

Therefore do **not** claim yet that reading `gFakeStereo.activeEye` inside every `+0x2A2240` write is causally valid.

The active claim is now:

`BF3-R1-TWOKEY-EYE-CAMERA-BRIDGE`

with state anchor:

`COLD close SetActiveEye LEFT/RIGHT to accepted 0x160 camera packet ordering inside native major eye epochs before any IPD mutation`

## Native transform-writer recovery is demoted, not discarded

Open Beta PDB still exposes:

`fb::RenderView::setTransform(LinearTransform const&)` at beta RVA `0x0033C240`, length 228.

The beta RVA remains nonportable and no exact retail/VU `setupViews -> setTransform` xref is proven.

Recovering the exact native physical transform writer remains useful for:
- confirming whether any hidden native physical baseline exists before the 0x160 mutation;
- neutralizing/calibrating it if necessary;
- preventing double-IPD in production.

But it is no longer the first blocker for the **causal** question because executed output already establishes that the currently proven native optical result lacks the required physical 1/Z term, and the IPD mutation implementation itself already exists.

## First causal geometry experiment, defined but NOT authorized

After the eye-camera bridge is closed, mutate exactly one physical variable:

```text
+/- IPD/2 VIEW ORIGIN
```

using the current native eye state.

For this first causal test do not change:
- native projection;
- HMD rotation/center ownership;
- scheduler;
- AER;
- aim/weapon;
- OpenXR transport.

Dependent writes are mathematical closure of the camera-origin mutation:

```text
View
cameraPos
ViewProjection
sky ViewProjection
inverse ViewProjection when consumed
```

PASS:

```text
near-world disparity materially > far-world disparity
```

with a new physical component approximately:

```text
d(Z) = C_legacy + f * B / Z
```

FAIL:
- disparity remains effectively constant;
- camera packets do not observe opposing native eye states;
- eye sign/ownership is stale or cross-contaminated;
- frozen Two-Key/HDR baseline regresses.

Only after this physical term is causally proven should legacy S/C screen-width optics be neutralized/replaced and exact OpenXR asymmetric FOV become the production projection owner.

## Production temporal rule remains

A final XR graft must keep current and previous same-eye optics coherent before ViewState compilation:

```text
CURRENT_LEFT  <- current LEFT semantics
CURRENT_RIGHT <- current RIGHT semantics
PREV_LEFT     <- previous LEFT semantics
PREV_RIGHT    <- previous RIGHT semantics
```

Exact final `ViewState` mapping is still unresolved, but it is downstream of the current eye-camera ordering bridge.

No LIVE is authorized by this convergence.
