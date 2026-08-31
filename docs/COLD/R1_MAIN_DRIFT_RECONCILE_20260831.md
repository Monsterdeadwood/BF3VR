# BF3VR R1 — MAIN DRIFT RECONCILIATION — 2026-08-31

PROJECT: BF3VR
ROLE: R1
CLAIM_ID: `BF3-R1-TWOKEY-EYE-CAMERA-BRIDGE`
TARGET_ID: tested BF3/VU Two-Key exact runtime lineage
EVIDENCE_CLASS: `LIVE_RESULT_EXACT` provenance correction + preserved source lineage
SCOPE: `COLD_ONLY`
BASE_MAIN_SHA: `a1a0ffc3e7fc52469404fbfcb37a6cb3c6d61a3d`
LOCKED_BASELINE: native Two-Key same-Present LEFT/RIGHT scheduler + HDR eye checkpoint
CONFLICT_WITH_LOCKED: NO

## Drift observed
Accepted `main` promoted the active-eye provenance correction through promotion PR #18. The semantic correction is:
- executed active-eye proof is `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip` with nvSetEyeL=4079, nvSetEyeR=4079, 8158 total selections, 408 Presents and 7750 opposite same-Present transitions;
- `BF3VR_NVAPI_STEREO_HANDLE_EMULATOR_RESULT_20260815_152823` is a NEGATIVE ancestor with SetActiveEye R=0 L=0 M=0;
- preserved scheduler source still supplies RIGHT=1 LEFT=2 MONO=3 and the fake-handle activeEye storage semantics.

## Reconciliation
The R1 COLD model now uses the corrected evidence identities above. No claim status, scheduler fact, physical-IPD conclusion or current primary fact changes.

The active R1 question remains:
`eyeEpoch -> concrete 0x160 camera-CB generation -> VS slot2 bind -> consuming Draw`.

The old 15-Aug result is not used as executed active-eye proof anywhere in this lane after this reconciliation.

## COLD_FACTS
- native LEFT/RIGHT SetActiveEye execution is already proven by the Two-Key RESULT;
- ordering from eyeEpoch to the concrete camera-CB generation consumed by eye-owned draws remains unproven.

## INFERENCES
None promoted by this reconciliation.

## STILL_UNKNOWN
Which concrete 0x160 generation is actually consumed by LEFT versus RIGHT native draws, and where the first reproducible L/R matrix divergence appears.

## PROMOTION_TEST
Unchanged. Exact source recovery and causal consumed-CB correlation must close before any physical-IPD LIVE mutation is authorized.

## STOP_RULE
Do not reopen the scheduler or treat provenance reconciliation as new runtime proof. Do not fast-forward this COLD branch merely to erase its pinned base-main history.
