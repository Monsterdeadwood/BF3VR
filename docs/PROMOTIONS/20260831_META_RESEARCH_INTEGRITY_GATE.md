# META PROMOTION — RESEARCH INTEGRITY GATE — 2026-08-31

CLAIM_ID: `META-RESEARCH-INTEGRITY-GATE`
ROLE: `META`
EVIDENCE_CLASS: `CONTROL_PLANE`
PRIOR_SCOPE: documented process only
NEW_SCOPE: automated advisory CI gate
RUNTIME_CLAIM_CHANGE: NONE
BASELINE_CHANGE: NONE

## Purpose
Add an automated second line of defense because private-repository rulesets/branch protection are not available through the current account/integration path.

## Gate
- PR into `main` must originate from `promote/*`.
- PR must contain a `docs/PROMOTIONS/*.md` promotion record.
- promotion PR may not wholesale-import `docs/COLD/`.
- pushes to `cold/**` and `live/**` are checked for writes to canonical truth/control files.

## Limit
This workflow is advisory unless GitHub branch protection requires the check. It cannot prevent a repository owner from bypassing it with a direct merge/push. Canonical process law therefore remains required.

## Canonical delta
- `.github/workflows/research-integrity-gate.yml`
- this promotion record

No renderer, runtime, RESULT, PROVEN, FALSIFIED, STATE or NEXT claim changes.
