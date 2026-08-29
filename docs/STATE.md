# BF3VR State

Updated: **2026-08-29 after recovery/reconciliation of the Aug-28 native-output and HDR-eye lineage.**

Canonical detail: `docs/SYNC.md` and `research/HDR_R1_RECONCILIATION_20260829.md`.

## STATUS

**ACTIVE — R1 NATIVE ENGINE STEREO / COLD OPTICS-SEAM CLOSURE.**

No new LIVE/BAT/DLL/oracle/probe is justified yet.

The old 2026-08-27 gate `recover V50 + 040514 + v1.24 before doing anything` is superseded. Post-Two-Key eye/output evidence and the HDR checkpoint have now been recovered far enough to move the renderer gate upstream to per-eye optical/view ownership.

## HIGHEST PROVEN RENDERER MILESTONE

### 1. Native same-Present scheduler

`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`

Full-gate condition:
- Frostbite stereo enabled;
- activated NV stereo gate forced.

Observed:
- LEFT=4079;
- RIGHT=4079;
- opposite-eye same-Present transitions=7750;
- draws/depth-clears/full-size RT work approximately doubled.

**PROVEN:** Frostbite application-side native LEFT/RIGHT eye epochs execute inside one Present.

### 2. Complete same-Present HDR world eye checkpoint

`BF3VR_NATIVE_HDR_SNAPSHOT_RESULT_20260828_181930.zip`

Recovered result:

```text
HDR_SNAPSHOTS=4
HDR_PAIRS=2
HDR_PAIRS_BYTE_DIFFERENT=2
HDR_PAIRS_BYTE_IDENTICAL=0
HDR_AMBIGUOUS_MAJOR_CANDIDATES=0
HDR_NO_CANDIDATE_MAJOR_EPOCHS=0
```

Same logical resource in that process:

```text
F=0x3078B9F4
2560x1440
R16G16B16A16_FLOAT
SRV|RTV|UAV
```

Saved previews contain complete lit Battlefield world imagery, including geometry, weapon/hand, fog/smoke/fire, lighting and materials.

Therefore:

```text
NATIVE SAME-PRESENT L/R MAJOR SCHEDULE = PROVEN
COMPLETE FP16 HDR WORLD LEFT           = PROVEN
COMPLETE FP16 HDR WORLD RIGHT          = PROVEN
SERIAL SAME-RESOURCE EYE REUSE         = PROVEN
```

A persistent Frostbite `TextureLeft` plus `TextureRight` pair is not required.

## IMPORTANT EVIDENCE CORRECTION

The HDR result clearly proves distinct same-Present eye images and rejects ordinary temporal camera motion as their cause. It does **not** currently justify the stronger canonical statement `depth-dependent Quest-correct binocular disparity = PROVEN`.

Recovered measurements include median same-Present L/R horizontal displacement around 20 px in 1280x720 previews with nearly zero vertical displacement and adjacent LEFT->LEFT temporal displacement around zero.

However the preserved quantitative excerpt behind the earlier promotion does not provide an explicit near/mid/far disparity table, while stricter parallel analysis reported the world largely collapsing under one horizontal translation, consistent with the earlier P7798 depth samples.

Current conservative state:

```text
DISTINCT SAME-PRESENT HDR EYE IMAGES    = PROVEN
TEMPORAL ALIAS                          = FALSIFIED
PHYSICAL 1/Z BINOCULARITY               = NOT_PROVEN
QUEST PHYSICAL IPD IN ENGINE            = UNKNOWN
QUEST ASYMMETRIC FOV IN ENGINE          = UNKNOWN
```

Do not carry forward the older `DEPTH-DEPENDENT BINOCULARITY = PROVEN` label without new explicit depth-binned or causal evidence.

## CAMERA / HMD OWNERSHIP

Retain:

```text
CENTER_CAMERA = BODY * HMD_CENTER
```

CameraEntity/TakeControl controls the actual game camera. HMD center transform is applied exactly once.

Per-eye native construction may add only eye-relative translation/optics and projection. A second full HMD rotation downstream is forbidden.

## OPENXR / TRANSPORT FOUNDATION

PROVEN ancestry remains:
- BF3 x86 D3D11 -> x64 OpenXR GPU transport;
- real BF3 pixels reached Quest/OpenXR;
- true two-eye `XrCompositionLayerProjection` infrastructure exists;
- CameraEntity, controller and aim plumbing have coexisted with OpenXR historically.

Transport existence is not the current problem.

## POST-TWO-KEY OUTPUT LINE — RECLASSIFIED

Recovered facts:
- complete major pairs are stably LEFT -> RIGHT;
- one logical resource can contain sequential LEFT then RIGHT eye contents;
- missing RIGHT captures in early v0.3.x were capture-selection/readback failures, not right-eye absence;
- heuristic strongest-RGBA8 selection later captured G-buffer-like resources and is retired;
- semantic phase/role matters more than COM pointer identity.

Do not build another generic native-eye/output/ABI observer.

## CURRENT R1 GATE

**Close the exact per-eye optics/view compiler seam before matrix/view-state derivation.**

Target chain:

```text
XrView epoch
 -> CameraEntity center
 -> GameRenderViewParams
 -> setupViews
 -> per-eye WorldViewDesc / RenderView      <-- COLD TARGET
 -> buildProjectionMatrix / updateMatrices
 -> createViewStates
 -> deferred/effects
 -> proven FP16 HDR L/R checkpoint
```

Need exact-retail/VU proof of:
1. earliest semantic LEFT/RIGHT view owner;
2. physical eye-origin translation field/path;
3. per-eye projection/FOV compilation;
4. `viewportOffset` / projection-center semantics;
5. pair-generation/tracking ownership;
6. dependent View/PV/inverse/history generation.

## v1.24 REUSE RULE

Late v1.24 remains useful only as a donor for the missing eye-origin/dependent-matrix operation:

```text
shift = 0.5 * ipdM * stereoScale * eyeSign
cameraEye = cameraCenter + CameraEntity.left * shift
```

with coherent View/cameraPos/PV/sky-PV/inverseVP closure and no second HMD rotation.

Its adjacent-frame/pairlock scheduling is not the current parent architecture.

## ARCHITECTURE RANKING

1. **R1 Frostbite native same-Present scheduler + exact per-eye OpenXR optics graft + proven FP16 HDR checkpoint.**
2. Existing GPU pair/OpenXR transport ancestry for delivery after native eye completion.
3. V50 and late v1.24 as targeted donor/integration evidence only.
4. V42/V431 center-depth reprojection as fallback plumbing only.
5. AER adjacent-frame as diagnostic only.

## FALSIFIED / STOP

- single-center depth reprojection as final normal VR;
- adjacent-frame AER as final stereo;
- `+0x2A3020` full RenderView reentry;
- View-only matrix surgery;
- V431 weapon-offset readback as physical Touch placement;
- persistent separate L/R textures as a required model;
- strongest-compatible-RGBA8 ranking as final eye selector;
- real NVIDIA driver auto-stereo as explanation for Two-Key fake-handle render work;
- re-running generic eye-output/ABI discovery now that the HDR checkpoint is closed;
- double HMD application.

## LIVE STATUS

**LIVE = NO.**

`WHY NOT COLD` is still false for the per-eye semantic compiler seam.

Only after that seam is exact-retail/VU closed may a single causal per-eye-origin experiment be considered under the mandatory five-line PREFLIGHT.