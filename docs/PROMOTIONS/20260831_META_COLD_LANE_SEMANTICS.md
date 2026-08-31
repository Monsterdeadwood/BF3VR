# META PROMOTION - COLD LANE SEMANTICS - 2026-08-31

CLAIM_ID: `META-COLD-LANE-SEMANTICS`
ROLE: `META`
EVIDENCE_CLASS: `CONTROL_PLANE`
RUNTIME_CLAIM_CHANGE: NONE
BASELINE_CHANGE: NONE
CANONICAL_CLAIM_STATUS_CHANGE: NONE

## Problem
`docs/ACTIVE_CLAIMS.md` used the word "active" for branch/concurrency ownership while `CLAIM_GRAPH.json` uses `ACTIVE` as canonical claim lifecycle status. Those are different dimensions and could be confused by future chats/tools.

## Fix
Keep the compatibility filename but redefine it explicitly as the ACTIVE COLD LANES REGISTRY. Add a `COLD_LANE` identity and a separate `CANONICAL_BINDING` field. `UNBOUND_COLD_LANE` has no canonical claim-status authority.

## Authority
`CLAIM_GRAPH.json` + `RESEARCH_CONTRACT.yaml` + canonical state remain the only owners of canonical ACTIVE/PENDING/QUEUED/PROVEN/FALSIFIED/SUPERSEDED status.

No research fact, baseline, claim status, STATE/SYNC/NEXT or LIVE authorization changes.
