# BF3VR — EVIDENCE BOUNDARY

CONTROL_PLANE_REV: 1

This file defines the hard boundary between locked knowledge and ongoing COLD research. It applies across R1/R2/R3/R4 and across chats.

## Two independent axes

Every claim must have both an evidence class and a promotion scope.

### Evidence class
1. `LIVE_RESULT_EXACT` — executed exact-target RESULT/capture with a valid baseline and interpretable causal outcome.
2. `TARGET_STATIC_EXACT` — exact-target bytes, disassembly, xrefs, ABI, symbols, structures or deterministic source/package audit.
3. `PRESERVED_TARGET_SOURCE` — preserved source from the exact runtime lineage whose identity is established.
4. `DONOR_BETA_HINT` — donor, beta, debug, symbols from a non-identical build, public SDK or analogous project.
5. `PLAN_SUMMARY_PREPARED` — prose, ticket, prepared package, hypothesis, architecture note or generated candidate not yet independently verified.

### Promotion scope
- `GLOBAL_LOCKED` — protected project fact/baseline. May be used by every role.
- `ROLE_PROVEN` — proven inside one role/claim boundary only.
- `COLD_ONLY` — exact or strongly supported COLD fact/inference that may narrow UNKNOWN/NEXT but may not rewrite locked runtime truth.
- `CANDIDATE_ONLY` — candidate generator only.

## Promotion law

- A clean `LIVE_RESULT_EXACT` may promote a claim to `ROLE_PROVEN` or `GLOBAL_LOCKED` only at the exact scope actually demonstrated.
- `TARGET_STATIC_EXACT` and `PRESERVED_TARGET_SOURCE` may prove byte/ABI/control-flow/data-layout facts. If the claim is about runtime ownership, visual effect, cadence or causal behavior, the default scope remains `COLD_ONLY` until execution closes that runtime edge.
- `DONOR_BETA_HINT` can never promote a retail BF3/VU fact by itself.
- `PLAN_SUMMARY_PREPARED` is never evidence that the planned behavior exists.
- A user headset verdict may prove the observed visual symptom/acceptance of that exact run, but not hidden ABI, ownership or internal callgraph semantics by itself.

## Contamination barrier

A COLD role/branch must not directly rewrite or silently reinterpret:
- protected baseline identity;
- `GLOBAL_LOCKED` facts;
- exact executed PASS/FAIL;
- a closed FALSIFIED path;
- another role's `ROLE_PROVEN` claim.

COLD work may:
- add exact static facts under its own role;
- rank candidates;
- narrow `STILL UNKNOWN`;
- replace a weak hypothesis with a stronger hypothesis;
- define the next single-primary-fact experiment;
- record a conflict with locked evidence.

If COLD evidence conflicts with a locked fact, keep the locked fact unchanged and record `CONFLICT_WITH_LOCKED`. The next step is an exact reconciliation experiment or exact-target proof, not silent promotion.

## Cross-role import law

Evidence imported from another BF3VR role is `BORROWED_EVIDENCE` by default. It can be reused as substrate/candidate evidence, but it does not become proof for the receiving role's different claim until the receiving claim is independently closed.

## FALSIFIED reopening law

A closed path is reopened only by materially contradictory exact-target evidence at the same causal layer or stronger. Donor analogy, new prose, a prepared build or a differently scoped COLD inference is insufficient.

## Storage law

- Locked facts remain in canonical `PROVEN/STATE/EVIDENCE` documents.
- Ongoing COLD work belongs under `docs/COLD/` or an explicitly role-scoped research document marked `SCOPE=COLD_ONLY`.
- Portfolio and sync documents are navigation/convergence views. They do not outrank exact evidence.

## Required promotion record

Before a COLD claim is promoted, record:
`CLAIM_ID`, exact target/build, role, prior scope, new scope, evidence artifact/source identity, PASS/FAIL logic, baseline status, contradictions resolved, and the exact authoritative documents being updated.

No promotion by wording drift.
