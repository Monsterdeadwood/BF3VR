# BF3VR — BRANCH / PROMOTION POLICY

Updated: 2026-08-31.

This policy prevents COLD research from contaminating accepted project truth.

## Branch classes

### `main`
Accepted canon only: governance, exact evidence records, `GLOBAL_LOCKED`, `ROLE_PROVEN`, current accepted STATE/SYNC/NEXT, and historical evidence already reconciled.

### `cold/<role>/<claim>`
Research-only. May contain COLD analysis, static harvests, candidate ranking, read-only analyzers, tickets and role-scoped notes.

Active COLD lanes:
- `cold/r1/consumed-camera-cb`
- `cold/r3/render-graph`

Legacy `research/r1-*` branches are preserved as historical COLD evidence. They are NOT wholesale-merge sources. In particular `research/r1-twokey-eye-camera-bridge` is diverged and modifies canonical docs; treat it as quarantined history/candidate evidence.

### `live/<role>/<claim>/<run>`
Created only after COLD saturation and the exact five-line LIVE preflight. MUST be created fresh from current `main`, never from a COLD branch. Copy in only the bounded experiment delta required to test one PRIMARY FACT.

### `promote/<role>/<claim>`
Created fresh from current `main` only after an exact static claim is independently promotable or after a valid LIVE RESULT. Contains only the accepted promotion delta: promotion record, POSTFLIGHT, evidence index, and the minimum authoritative `PROVEN/FALSIFIED/STATE/NEXT/SYNC` changes.

## Hard no-wholesale-merge law
- NEVER merge `cold/*` into `main` wholesale.
- NEVER merge `live/*` into `main` wholesale.
- Promotion is claim-scoped reconstruction on a fresh `promote/*` branch.
- A valid FAIL can promote to FALSIFIED if the experiment transport and baseline were valid.

## Canonical-file write barrier on COLD
COLD branches must not modify as authoritative truth:
- `docs/PROVEN.md`
- `docs/FALSIFIED.md`
- `docs/STATE.md`
- `docs/SYNC.md`
- `docs/NEXT.md`
- `LATEST_SYNC.md`
- protected baseline/manifests or global claim state.

If COLD needs to propose changes, write shadow drafts under `docs/COLD/` with `SCOPE=COLD_ONLY`.

## Promotion gate
A promotion must record:
`CLAIM_ID`, ROLE, exact target/build, evidence class, prior scope, new scope, exact artifact/source identity, PASS/FAIL logic, baseline status, contradictions resolved, and exact canonical files changed.

Runtime/visual/cadence/causal ownership cannot be promoted from static evidence alone unless the claim itself is strictly static.

## Cross-role law
R1/R2/R3/R4 evidence is borrowed by default. A role may reuse it as substrate/candidate evidence but cannot silently promote another role's claim into its own scope.

## Read order before work
1. `docs/EVIDENCE_BOUNDARY.md`
2. `docs/BRANCH_PROMOTION_POLICY.md`
3. `docs/PORTFOLIO_SYNC_20260831.md`
4. assigned ROLE_LOCK state/evidence
5. exact RESULT/source for the active claim
