# BF3VR — RUNTIME / RESEARCH BASELINE

Updated: 2026-08-27.

## STATUS
**ACTIVE RESEARCH, NO PLAYABLE GOLDEN.**

This file is a protected-baseline contract, not authorization for new LIVE work.

## NO PLAYABLE GOLDEN CLAIM
No BF3 build is currently promoted as a reproducible fully playable final stereo build. Historical MVP/AER/depth/full-VR variants are evidence and donors.

## PROTECTED FOUNDATION — MUST NOT REGRESS
- Venice Unleashed historical baseline build 20939;
- VeniceEXT 1.16.0;
- CameraEntity/LinearTransform control path works;
- body-follow + HMD 6DoF reached actual BF3 camera;
- head bone45 hide works;
- x86 D3D11 -> x64 shared GPU -> OpenXR color transport works;
- true two-eye `XrCompositionLayerProjection` path exists;
- main 0x160 / 352-byte camera packet is numerically correlated;
- downstream PS/VS/CS inverse-VP/deferred camera families are identified;
- AER can produce distinct eye geometry but is temporally incoherent as final stereo;
- Two-Key native same-Present scheduler is causally proven when Frostbite stereo and NvAPI activation gates are both open;
- V42/V431 prove center camera/depth/OpenXR/controller/aim plumbing can run end-to-end.

## CURRENT STRONGEST RENDERER BASELINE FACT
`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`:
- engine stereo only: L/R=0/0, ~1x work;
- engine stereo + forced NvAPI `IsActivated`: L/R=4079/4079, 7750 opposite-eye same-Present transitions, ~2x render work.

This baseline must survive any future mutation.

## FULL-VR BASELINE LESSONS
### V42
Working center-color+depth reprojection integration with Right Touch/aim. Useful donor/baseline for transport and interaction plumbing.

### V43
Observer-core Draw-hook installation failed; this is infrastructure failure only.

### V431
Observer/core repair restored full center/depth/OpenXR/controller/head plumbing, but eye captures/postmortem falsify one-center-frame depth warp as final normal VR due disocclusion tearing.

Weapon-offset write/readback also does not prove physical Right Touch placement.

### V50
Actual RESULT exists, verdict still UNKNOWN until payload recovery.

## CURRENT PRIMARY ARCHITECTURE
Two-Key native same-Present scheduler + existing post-Two-Key native eye/output/ABI continuation.

## PRESERVED FALLBACK
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`  
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d`.

Retain as transport/fallback technology only. Do not promote one-center-frame depth reprojection back to final normal VR.

## CURRENT RESUME RULE
Before any LIVE:
1. read `docs/SYNC.md`, `docs/STATE.md`, `docs/NEXT.md`, `research/EVIDENCE_HANDOFF_20260827.md`;
2. cold-recover V50 payload;
3. cold-recover post-Two-Key native-eye/output/pair/ABI results;
4. cold-recover late v1.24 verdicts/captures;
5. only then define one exact missing fact;
6. write five-line PREFLIGHT;
7. mutate one thing while preserving all protected foundation facts.

## DO NOT REGRESS
- no adjacent-frame AER as final stereo;
- no one-center depth warp as final normal VR;
- no CameraEntity rediscovery;
- no `+0x2A3020` full RenderView claim;
- no View-only patch as coherent eye state;
- no broad F-key/NVAPI tuning loops;
- no duplicate native-eye/output/ABI observers before existing result recovery;
- no controller/weapon polish displacing renderer ownership closure.
