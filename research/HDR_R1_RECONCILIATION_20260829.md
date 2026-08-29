RESEARCH_DOC_CLASS: CONVERGENCE
EVIDENCE_ID: BF3-EV-HDR-R1-CONVERGENCE-20260829
CLAIM_ID: BF3-R1-OPTICS-SEAM

# BF3VR — HDR / R1 EVIDENCE RECONCILIATION — 2026-08-29

Purpose: reconcile the Aug-28 post-Two-Key/HDR evidence that was recovered after the 2026-08-27 GitHub checkpoint. This is a state/evidence correction only. No renderer code, package or LIVE experiment is changed here.

## Evidence precedence used

1. Executed exact-result observations and saved image analysis.
2. Exact-source/runtime interpretation of the same result.
3. Later role/handoff summaries only when they do not overstate the underlying measurements.

A confident summary sentence does not upgrade a weaker measurement.

## 1. Post-Two-Key output ownership is no longer an open discovery problem

The recovered output lineage establishes stable application-side stereo eye epochs inside the same Present. Across multiple runs complete major pairs are consistently LEFT -> RIGHT.

The old requirement to find persistent `TextureLeft` / `TextureRight` is retired. Frostbite reuses logical resources serially across eye epochs, so resource pointer identity is not image identity.

The RGBA8 capture lineage also showed why early RIGHT captures were missing: selector/readback policy, especially dominant FP16 fmt=10 targets being rejected by RGBA8-only capture. Those instrument failures are not evidence that RIGHT rendering was absent.

## 2. Late RGBA8 carrier role was recovered but is not the preferred production eye checkpoint

Two independent processes showed a stable late composited carrier role despite different COM pointers. This established that the renderer can be tracked by semantic phase/role rather than hard-coded texture address.

However, later `strongest compatible RGBA8` ranking captured false-color/G-buffer resources in valid L/R pairs. Therefore heuristic RTV ranking is closed as a production eye-source selector.

## 3. `BF3VR_NATIVE_HDR_SNAPSHOT_RESULT_20260828_181930.zip` closes the image-source gate

Recovered executed-result observations:

```text
HDR_SNAPSHOTS                  = 4
HDR_PAIRS                      = 2
HDR_PAIRS_BYTE_DIFFERENT       = 2
HDR_PAIRS_BYTE_IDENTICAL       = 0
HDR_AMBIGUOUS_MAJOR_CANDIDATES = 0
HDR_NO_CANDIDATE_MAJOR_EPOCHS  = 0
```

Both eye snapshots came from the same logical full-size HDR resource in that process:

```text
F = 0x3078B9F4
2560 x 1440
DXGI_FORMAT_R16G16B16A16_FLOAT
bind 0xA8 = SRV | RTV | UAV
```

Observed major workload was approximately LEFT ~595 draws and RIGHT ~635-636 draws.

Saved previews were visually classified as complete lit BF3 world images containing geometry, weapon/hand, tunnel/rocks, fire/smoke/fog, lighting and materials. They were not false-color G-buffer/debug output.

Provenance counters also showed `F` is actively consumed/rewritten in the stock pipeline (`HDR_PS_SRV_READS=85`, `HDR_CS_UAV_WRITES=82`) rather than simply being preserved through a CopyResource/Resolve chain (`HDR_COPY_EVENTS=0`, `HDR_RESOLVE_EVENTS=0`).

### Accepted promotion

```text
SAME_PRESENT_NATIVE_HDR_LR_CHECKPOINT = PROVEN
COMPLETE_LIT_WORLD_HDR_PER_EYE        = PROVEN
SHARED_LOGICAL_RESOURCE_SERIAL_REUSE  = PROVEN
```

This supersedes the 2026-08-27 GitHub statement that exact image-bearing L/R ownership was still unread.

## 4. Temporal alias is not a sufficient explanation for the HDR L/R difference

For the recovered HDR pairs, one analysis measured approximately:

```text
P6868 L <-> R: horizontal ~20.015 px, vertical ~0.003 px
P6869 L <-> R: horizontal ~20.019 px, vertical ~0.002 px
P6868 LEFT <-> P6869 LEFT temporal: horizontal ~0.002 px
```

Therefore the L/R difference is tied to opposite eye epochs, not ordinary camera motion between adjacent Presents.

Accepted:

```text
L_R_DIFFERENCE_IS_ONLY_TEMPORAL_MOTION = FALSIFIED
```

## 5. Important demotion: the evidence above does NOT by itself prove physical 1/Z binocular disparity

One parallel analysis promoted the HDR pair to `REAL SAME-PRESENT HDR STEREO = PROVEN` and described depth-dependent disparity, but the preserved quantitative excerpt provides median L/R shift and temporal control, not a near/mid/far disparity table.

A stricter parallel analysis of the same HDR result reported that thousands of world features remain close to a common horizontal shift, consistent with the earlier P7798 result in which very different depths all measured about 39-41 px at full resolution and residuals after one global translation were sub-pixel for most features.

There is no newly recovered executed `+/-IPD/2` causal result between the HDR result and the later R1 role summary that would independently promote physical 1/Z disparity.

Therefore the later summary claim:

```text
DEPTH-DEPENDENT BINOCULARITY = PROVEN
```

is DEMOTED as an overclaim pending explicit depth-binned or causal evidence.

Conservative current classification:

```text
DISTINCT SAME-PRESENT HDR EYE IMAGES      = PROVEN
PHYSICAL QUEST-CORRECT 1/Z BINOCULARITY   = NOT_PROVEN
LEGACY NATIVE OPTICS ALONE ARE SUFFICIENT = NOT ACCEPTED
```

The project should not rebuild the image-source investigation around this ambiguity. The correct next question is optical/view ownership upstream.

## 6. Current R1 architecture and missing edge

Retained ownership model:

```text
BODY / GAMEPLAY
      x
HMD CENTER 6DoF
      -> CameraEntity center camera
      -> Frostbite native stereo fan-out
      -> per-eye WorldViewDesc / RenderView
      -> derived matrices / view states
      -> deferred / lighting / effects
      -> MAJOR HDR F_LEFT / F_RIGHT
```

HMD center transform must be applied exactly once. Per-eye construction must add only eye-relative optics/translation and projection, not another full HMD rotation.

Highest-information COLD target:

```text
XrView epoch
   -> earliest native per-eye WorldViewDesc / RenderView semantic owner
   -> buildProjectionMatrix / updateMatrices
   -> createViewStates
```

Need to close:
- where physical eye-origin translation belongs;
- where per-eye projection/FOV is compiled;
- relation of `viewportOffset` / projection-center fields to final P02/P12;
- whether one coherent XR tracking epoch can feed both native eye objects;
- which dependent matrices/history are generated automatically downstream.

Open Beta PDB/reverse-SDK names are candidate generators only. Retail/VU identity remains required before mutation.

## 7. v1.24 is now a donor for the missing operation, not the current scheduler authority

Recovered v1.24 source contains a useful candidate operation:

```text
shift = 0.5 * ipdM * stereoScale * eyeSign
cameraEye = cameraCenter + CameraEntity.left * shift
```

with coherent updates to View translation, camera position, PV, sky PV and inverseVP, while avoiding a second HMD rotation.

This is mechanically aligned with the current missing R1 edge, but it must be transplanted only after the exact post-Two-Key per-eye semantic owner is closed. Do not revive v1.24 adjacent-frame/pairlock scheduling as the parent architecture.

## 8. Current gate

```text
CURRENT_R1_GATE = COLD close exact OpenXR LEFT/RIGHT optics insertion seam inside Frostbite native eye construction
FIRST_MISSING_EDGE = XrView epoch -> earliest native per-eye WorldViewDesc/RenderView before dependent matrix/view-state derivation
```

No new LIVE is authorized by this reconciliation.

Only after the exact seam is cold-closed may a future causal LIVE be considered. Its single mutation should be physical per-eye origin translation with required dependent camera-state closure, leaving scheduler/HMD/OpenXR/weapon paths otherwise unchanged. Exact five-line PREFLIGHT remains mandatory.