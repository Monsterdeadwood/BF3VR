# BF3VR — STATE SYNC

Snapshot reconciled: **2026-08-29 after recovery of Aug-28 post-Two-Key output and HDR-eye results.**

This file is the canonical cross-branch synchronization checkpoint. Older 2026-08-27 result-recovery wording is historical.

Primary reconciliation note:
- `research/HDR_R1_RECONCILIATION_20260829.md`

## PROJECT STATUS

**ACTIVE — R1 NATIVE ENGINE STEREO, COLD OPTICS-SEAM CLOSURE.**

No new intrusive LIVE is currently authorized.

The project has moved past the questions:
- does Frostbite execute same-Present native L/R work?
- where is a complete image-bearing world checkpoint?
- do we need persistent `TextureLeft` / `TextureRight` objects?

Those are now sufficiently closed for the current gate.

## STRONGEST CAUSAL SCHEDULER FACT

Artifact:
`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`

With Frostbite stereo enabled but no forced NvAPI activation:
- L/R switches = 0/0;
- render work stayed approximately control-level.

With Frostbite stereo enabled AND NvAPI `IsActivated=true` forced:
- LEFT = 4079;
- RIGHT = 4079;
- opposite-eye same-Present transitions = 7750;
- draws/depth-clears/full-size RT work approximately doubled.

**PROVEN:** the tested BF3/VU renderer enters application-side native LEFT/RIGHT eye epochs inside one Present when both gates are open.

Important: the Two-Key fake stereo handle did not hand fake eye state to the real NVIDIA driver. The doubled renderer work is Frostbite/application behavior, not proof of driver-generated hidden second-eye rendering.

## POST-TWO-KEY EYE BOUNDARY / RESOURCE MODEL — RECOVERED

Recovered Aug-28 evidence closes the old 2026-08-27 `unread post-Two-Key output` gate.

Across multiple executed runs complete major pairs are stably ordered:

```text
LEFT major -> RIGHT major
```

The renderer may reuse one logical D3D11 resource serially across eye epochs. Therefore:

```text
same resource pointer != same eye image
```

Persistent separate Frostbite `TextureLeft` / `TextureRight` identities are not required.

Early RGBA8 capture failures were instrument-selection failures, especially when a dominant RIGHT target was FP16 fmt=10 while the readback path accepted only RGBA8.

The later `strongest compatible RGBA8` ranking strategy also captured false-color/G-buffer resources and is closed as a production eye-source selector.

## COMPLETE HDR WORLD EYE CHECKPOINT — PROVEN

Artifact:
`BF3VR_NATIVE_HDR_SNAPSHOT_RESULT_20260828_181930.zip`

Recovered exact result observations:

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
R16G16B16A16_FLOAT
bind 0xA8 = SRV | RTV | UAV
```

Observed eye workload:
- LEFT approximately 595 draws;
- RIGHT approximately 635-636 draws.

Saved previews were visually classified as complete lit BF3 world images containing geometry, weapon/hand, tunnel/rocks, fire/smoke/fog, lighting and materials.

Provenance:

```text
HDR_PS_SRV_READS  = 85
HDR_CS_UAV_WRITES = 82
HDR_COPY_EVENTS   = 0
HDR_RESOLVE_EVENTS= 0
```

Therefore:

```text
SAME_PRESENT_NATIVE_HDR_LR_CHECKPOINT = PROVEN
COMPLETE_LIT_WORLD_HDR_PER_EYE        = PROVEN
SHARED_LOGICAL_RESOURCE_SERIAL_REUSE  = PROVEN
```

Stop searching for another generic RTV/image owner unless this exact HDR semantic checkpoint is independently falsified.

## TEMPORAL CONTROL — PROVEN NARROWLY

Recovered pair measurements included approximately:

```text
P6868 L <-> R: horizontal ~20.015 px, vertical ~0.003 px
P6869 L <-> R: horizontal ~20.019 px, vertical ~0.002 px
P6868 LEFT <-> P6869 LEFT temporal: horizontal ~0.002 px
```

Therefore the observed same-Present L/R difference is not explained by ordinary camera motion between adjacent Presents.

## OPTICAL / PHYSICAL BINOCULARITY — DO NOT OVERCLAIM

A parallel summary promoted `DEPTH-DEPENDENT BINOCULARITY = PROVEN`, but the preserved quantitative excerpt supporting that promotion contains median L/R displacement and temporal control, not an explicit near/mid/far disparity table.

A stricter parallel analysis of the same HDR lineage reported thousands of world features remaining close to a common horizontal shift. Earlier P7798 depth samples were also approximately 39-41 px across near wall, mid ground, far background, far building, near ground and weapon, with sub-pixel residuals after one global translation for most features.

No newly recovered executed physical-eye-origin causal run exists between the HDR result and the later R1 role summary.

Canonical classification:

```text
DISTINCT SAME-PRESENT HDR EYE IMAGES      = PROVEN
TEMPORAL-ALIAS EXPLANATION                = FALSIFIED
QUEST-CORRECT PHYSICAL 1/Z BINOCULARITY   = NOT_PROVEN
LEGACY NATIVE OPTICS ALONE SUFFICIENT     = NOT_ACCEPTED
```

The old `DEPTH-DEPENDENT BINOCULARITY = PROVEN` wording is DEMOTED pending explicit depth-binned or causal proof.

## CAMERA / HEAD OWNERSHIP — RETAIN

Working chain:
`CameraEntityData -> EntityManager:CreateEntity -> Init(Realm_Client,true) -> FireEvent("TakeControl")`.

Retained facts:
- CameraEntity controls the actual BF3 camera;
- body-follow and HMD yaw/pitch/roll/XYZ reached the game camera;
- HMD center transform is applied once;
- head bone 45 hide works.

Ownership rule:

```text
CENTER_CAMERA = BODY * HMD_CENTER
```

Native eye construction may add eye-relative translation/optics. It must not apply a second full HMD rotation.

## OPENXR TRANSPORT — RETAIN

Proven ancestry:
- BF3 x86 D3D11 -> x64 OpenXR GPU color transport works;
- keyed/shared GPU transport has worked historically;
- real BF3 pixels have reached Quest/OpenXR;
- a true two-eye `XrCompositionLayerProjection` path exists.

The current R1 problem is not whether pixels can reach OpenXR.

## CURRENT R1 ARCHITECTURE

```text
OpenXR tracking / XrView epoch
            |
            v
BODY * HMD_CENTER
            |
     CameraEntity center
            |
            v
GameRenderViewParams
            |
         setupViews
            |
   per-eye WorldViewDesc / RenderView
            |       <--- CURRENT COLD TARGET
            v
buildProjectionMatrix / updateMatrices
            |
      createViewStates
            |
 deferred / lighting / effects
            |
 MAJOR HDR F_LEFT / F_RIGHT
            |
 immutable pair / proven GPU transport ancestry
            |
          OpenXR
```

## CURRENT GATE

**COLD close exact OpenXR LEFT/RIGHT optics insertion seam inside Frostbite native eye construction.**

First missing R1 edge:

```text
XrView epoch
  -> earliest exact-retail/VU per-eye WorldViewDesc / RenderView owner
  -> eye-origin + projection fields
  -> dependent matrix/view-state derivation
```

Need to close cold:
1. exact per-eye object/owner created by native fan-out;
2. where physical eye-origin translation belongs;
3. where per-eye FOV/projection is compiled;
4. relation of `viewportOffset` / projection-center state to P02/P12;
5. one coherent XR tracking generation feeding both native eye objects;
6. which dependent View/PV/inverse/history state Frostbite derives automatically.

Open Beta PDB/reverse-SDK symbols are candidates only, not retail proof.

## v1.24 ROLE

Late v1.24 is now a **donor for the missing eye-origin/dependent-matrix operation**, not scheduler authority.

Recovered source candidate:

```text
shift = 0.5 * ipdM * stereoScale * eyeSign
cameraEye = cameraCenter + CameraEntity.left * shift
```

with coherent View/cameraPos/PV/sky-PV/inverseVP updates and no second HMD rotation.

Do not revive adjacent-frame/pairlock scheduling from that lineage.

## V50 ROLE

V50 remains useful integration/source donor material, especially for controller/weapon and old XR plumbing. Its unresolved package verdict is no longer the highest renderer gate because stronger post-Two-Key and HDR pixel evidence has superseded the old recovery priority.

## FALSIFIED / CLOSED RETAINED

- adjacent-frame AER as final stereo;
- one-center-frame depth reprojection as final normal VR;
- V431 weapon-offset readback as physical Touch-owned weapon placement;
- `+0x2A3020` as full RenderView reentry;
- View-only camera surgery;
- `Client:UpdateFirstPersonTransform` as proven visible weapon owner;
- dedicated-server PDB renderer byte transfer;
- direct tested R24G8_TYPELESS shared-depth path;
- post-start NVAPI toggle alone as sufficient scheduler control;
- broad F-key tuning as resume strategy;
- TOTAL RECON as current primary path;
- searching for persistent separate L/R textures as a requirement;
- heuristic `strongest RGBA8` ranking as final eye-source ownership;
- NVIDIA driver auto-stereo as the explanation for the Two-Key fake-handle render work;
- duplicate native-eye/output/ABI probes after the recovered HDR checkpoint.

## LIVE LAW

No LIVE is authorized yet because the exact per-eye semantic compiler seam remains a COLD question.

Only after that seam is closed may a single causal eye-origin experiment be considered. It must use the exact five-line PREFLIGHT and preserve:
- Two-Key same-Present scheduler;
- CameraEntity center HMD exactly once;
- complete FP16 HDR L/R checkpoint;
- no AER;
- no weapon/aim mutation;
- no unrelated OpenXR transport rewrite.