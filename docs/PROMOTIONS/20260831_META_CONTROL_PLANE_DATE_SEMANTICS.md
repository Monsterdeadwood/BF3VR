# META PROMOTION - CONTROL-PLANE DATE SEMANTICS - 2026-08-31

CLAIM_ID: `META-CONTROL-PLANE-DATE-SEMANTICS`
ROLE: `META`
EVIDENCE_CLASS: `CONTROL_PLANE`
RUNTIME_CLAIM_CHANGE: NONE
BASELINE_CHANGE: NONE

## Problem
Legacy `RESEARCH_CONTRACT.yaml` includes `docs/*EVIDENCE*.md` in `evidence_globs`. `docs/EVIDENCE_BOUNDARY.md` carried a calendar `Updated:` date, so a later governance revision could be misclassified by `research_integrity.py` as newer research evidence and raise a false `STATE_STALE`.

## Fix
Replace the calendar update marker with `CONTROL_PLANE_REV: 1`. The boundary remains readable and auditable but no longer masquerades as dated research evidence.

## Why SYNC is not changed
No BF3 runtime/evidence fact changed. Advancing canonical research chronology merely for governance would contaminate the evidence timeline.

## Expected verification
Both `Research integrity` and `Research Integrity Gate` must PASS before merge.
