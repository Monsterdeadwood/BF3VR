# BF3VR R1 — PROMOTION RECORD — ACTIVE-EYE PROVENANCE

CLAIM_ID: `BF3-NATIVE-TWOKEY-SCHEDULER` / evidence edge `BF3-EV-TWOKEY-ACTIVE-EYE-CONTROL`
ROLE: R1
TARGET: tested BF3/VU Two-Key exact runtime lineage
PRIOR_SCOPE: canonical evidence record contained a provenance error
NEW_SCOPE: canonical evidence provenance corrected; claim status unchanged
EVIDENCE_CLASS: `LIVE_RESULT_EXACT` + preserved source lineage

## Exact evidence
Executed active-eye proof is `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`:
- nvSetEyeL = 4079
- nvSetEyeR = 4079
- total selections = 8158
- Presents = 408
- same-Present transitions = 7750
- opposite-eye same-Present transitions = 7750

`8158 - 7750 = 408`, consistent with exactly one first selection per Present and all subsequent same-Present transitions being opposite-eye.

The earlier `BF3VR_NVAPI_STEREO_HANDLE_EMULATOR_RESULT_20260815_152823` is a NEGATIVE ancestor with `SetActiveEye R=0 L=0 M=0`; it must not be cited as executed active-eye proof.

## Promotion delta
Only evidence provenance changes:
- repoint `BF3-EV-TWOKEY-ACTIVE-EYE-CONTROL` to the executed Two-Key result plus preserved scheduler source lineage;
- add `BF3-EV-NVAPI-152823-NO-ACTIVE-EYE` as explicit negative evidence.

No runtime code, current gate, baseline, claim status, LIVE authorization, R3 state or physical-IPD conclusion changes.

## Baseline / contradictions
BASELINE_STATUS: unchanged.
CONTRADICTION_RESOLVED: the 15-Aug negative result was incorrectly embedded in the active-eye evidence reference.

## Authoritative file delta
- `CLAIM_GRAPH.json`
- this promotion record

This is a claim-scoped evidence correction. The historical research PR is not a merge source.
