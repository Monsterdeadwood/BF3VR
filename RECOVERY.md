# BF3VR — Standalone Recovery Entry Point

Use this file when prior ChatGPT conversations/memory are unavailable.

## Read order
1. `LATEST_SYNC.md`
2. `docs/EVIDENCE_BOUNDARY.md`
3. `docs/BRANCH_PROMOTION_POLICY.md`
4. `CLAIM_GRAPH.json`
5. `docs/ACTIVE_CLAIMS.md`
6. `docs/STATE.md`
7. `docs/NEXT.md`
8. `docs/PROVEN.md`
9. `docs/FALSIFIED.md`
10. `docs/EXPERIMENTS.md`
11. newest relevant `docs/PROMOTIONS/*`, role evidence and exact RESULT/source corpus.

## Recovery law
Reconstruct `PROVEN / SUPPORTED / FALSIFIED / UNKNOWN / LAST GOLDEN / ACTIVE CLAIM / FIRST_MISSING_EDGE / DEPENDENCIES / BYTE GAPS` before proposing work.

Preserve role separation. Do not collapse R1/R2/R3/R4. Generic continuation never authorizes LIVE/build or a sibling-claim takeover.

Use `REUSE -> ADAPT -> FIX -> EXTEND -> NEW`. Existing `experiments/`, `research/`, `runtime/` and `tools/` are part of the recoverable project state and should be inspected before creating replacements.

Before any LIVE/build/injection/capture the owning role must state exactly:
`MISSING FACT / WHY NOT COLD / PASS / FAIL / BASELINE MUST HOLD`.

After every RESULT update POSTFLIGHT, STATE, evidence identity, HANDOFF/promotion, CLAIM_GRAPH, STOP RULE and `LATEST_SYNC.md` when the frontier changes.

## Evidence-byte rule
A prose claim or artifact filename is not equivalent to the raw RESULT. For every exact-target proof, recover filename + SHA256 + target identity + accessible immutable bytes. If bytes are missing, mark `IDENTITY_KNOWN / BYTES_MISSING` and do not overclaim reproducibility.
