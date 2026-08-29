RESEARCH_DOC_CLASS: SYNC

# BF3VR — EVIDENCE HANDOFF — 2026-08-29

Purpose: compact restart contract after recovering the Aug-28 post-Two-Key output/HDR evidence that supersedes the older 2026-08-27 recovery gate.

Canonical state:
- `docs/SYNC.md`
- `docs/STATE.md`
- `docs/NEXT.md`
- `research/HDR_R1_RECONCILIATION_20260829.md`

## PROVEN

1. **Two-Key native same-Present scheduler.** `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip` proves Frostbite native L/R eye epochs appear in one Present only when both engine stereo and activated stereo gate are open. L=4079, R=4079, opposite-eye same-Present transitions=7750, render work ~2x.
2. **Application-side ownership of doubled work.** In the fake-handle run fake eye selections were not forwarded to the real NVIDIA driver.
3. **Stable major eye ordering.** Complete post-Two-Key major pairs are consistently LEFT -> RIGHT.
4. **Complete FP16 HDR world eye checkpoint.** `BF3VR_NATIVE_HDR_SNAPSHOT_RESULT_20260828_181930.zip` produced 4 snapshots / 2 same-Present L/R pairs, both byte-different, from the same 2560x1440 R16G16B16A16_FLOAT SRV|RTV|UAV logical resource.
5. **Visual HDR semantics.** Saved previews contain complete lit BF3 world imagery, including geometry, weapon/hand, fog/smoke/fire, lighting and materials.
6. **Serial shared-resource eye model.** Same logical D3D11 resource identity can contain different sequential LEFT/RIGHT images. Pointer equality is not eye-image equality.
7. **Temporal alias rejected narrowly.** Same-Present L/R displacement is large while adjacent LEFT->LEFT temporal displacement is near zero in recovered HDR measurements.
8. **CameraEntity center ownership.** Body/HMD center camera path remains proven; HMD is applied exactly once.
9. **OpenXR transport ancestry.** x86 BF3 D3D11 -> x64 OpenXR and two-view projection submission capability remain proven.

## FALSIFIED / CLOSED

1. Persistent separate `TextureLeft` / `TextureRight` required.
2. Most-bound / strongest-compatible RGBA8 ranking as final eye-source selector.
3. Real NVIDIA driver auto-stereo as explanation for Two-Key fake-handle render work.
4. Adjacent-frame AER as final stereo.
5. Single-center depth reprojection as final normal VR.
6. View-only camera surgery.
7. `+0x2A3020` full RenderView reentry.
8. Double HMD application.
9. Rebuilding generic native-eye/output/ABI discovery after the HDR checkpoint.

## DEMOTED / NOT PROVEN

`DEPTH-DEPENDENT BINOCULARITY = PROVEN` is not accepted as canonical from the preserved HDR excerpt alone.

Accepted distinction:

```text
DISTINCT SAME-PRESENT HDR EYE IMAGES = PROVEN
TEMPORAL ALIAS = FALSIFIED
PHYSICAL QUEST-CORRECT 1/Z BINOCULARITY = NOT_PROVEN
```

A stronger promotion requires explicit depth-binned disparity or a causal physical-eye-origin experiment.

## CURRENT R1 GATE

**COLD close the exact per-eye optical/view compiler seam before derived matrices/view states.**

Target:

```text
XrView epoch
 -> CameraEntity center
 -> GameRenderViewParams
 -> setupViews
 -> per-eye WorldViewDesc / RenderView
 -> buildProjectionMatrix / updateMatrices
 -> createViewStates
 -> proven FP16 HDR LEFT / RIGHT
```

Need exact retail/VU proof of:
- earliest semantic LEFT/RIGHT view object;
- physical eye-origin field/path;
- per-eye FOV/projection compiler;
- candidate `viewportOffset`/projection-center semantics;
- one XR tracking generation across the pair;
- dependent View/PV/inverse/history generation.

## v1.24 ROLE

Use only as a mechanical donor for eye-origin/dependent-state closure:

```text
shift = 0.5 * ipdM * stereoScale * eyeSign
cameraEye = cameraCenter + CameraEntity.left * shift
```

Do not revive its adjacent-frame/pairlock scheduling as current architecture.

## NEXT

COLD only. Do not launch BF3 yet.

If exact per-eye ownership is cold-closed and only raster causality remains, the future single mutation is physical `+/-IPD/2` eye-origin translation with mathematically required dependent camera-state recomputation. Legacy projection/convergence, OpenXR transport, HMD center, scheduler, weapon and aim remain unchanged for that first causal test.

The mandatory five-line PREFLIGHT must be written at that time; this handoff does not authorize LIVE.