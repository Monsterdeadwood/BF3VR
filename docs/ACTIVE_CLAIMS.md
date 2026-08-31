# BF3VR — ACTIVE CLAIMS REGISTRY

CONTROL_PLANE_ONLY. This file records concurrency/branch ownership only. It is not evidence and cannot promote a claim.

## Active COLD lanes

| ROLE | CLAIM_ID | BRANCH | BASE_MAIN_SHA | STATUS | PRIMARY FACT | SCOPE |
|---|---|---|---|---|---|---|
| R1 | `BF3-R1-TWOKEY-EYE-CAMERA-BRIDGE` | `cold/r1/consumed-camera-cb` | `a1a0ffc3e7fc52469404fbfcb37a6cb3c6d61a3d` | `DRIFT_RECONCILE_REQUIRED` | bind native LEFT/RIGHT eyeEpoch to the concrete 0x160 camera-CB generation actually consumed by draws and locate first reproducible L/R matrix divergence | COLD_ONLY |
| R3 | UNASSIGNED | `cold/r3/render-graph` | `a1a0ffc3e7fc52469404fbfcb37a6cb3c6d61a3d` | `MAIN_DRIFT_ACK_REQUIRED` | reconstruct renderer ownership around the earliest native L/R optical divergence without promoting downstream 0x160 as the first split without proof | COLD_ONLY |

## Current drift classification
Current accepted main after promotion #18 includes a claim-scoped correction to active-eye evidence provenance: `BF3-EV-TWOKEY-ACTIVE-EYE-CONTROL` now points at the executed Two-Key RESULT, while the 2026-08-15 handle-emulator run is explicit negative evidence.

For R1 this touches the same active claim and MUST be reconciled before the COLD lane can authorize LIVE/promotion. Reconciliation means importing the corrected evidence identity/negative ancestor into the COLD reasoning state; it does not reopen the Two-Key scheduler claim or change the primary fact.

For R3 this is shared-substrate evidence drift. R3 must acknowledge the corrected active-eye provenance before relying on native-eye scheduler evidence, but the promotion does not itself prove or falsify the R3 renderer-graph claim.

Do not fast-forward either COLD ref merely to hide this drift.

## Claim collision law
Before creating a new BF3VR research branch, search this registry and existing branches. If the same ROLE + PRIMARY FACT already exists, REUSE/ADAPT/FIX/EXTEND that lane instead of opening a duplicate.

## Main drift law
`BASE_MAIN_SHA` pins the accepted world the COLD lane started from.

Before any COLD conclusion is used to authorize LIVE or promotion:
1. compare `BASE_MAIN_SHA..main`;
2. classify changes touching protected baseline, exact target identity, the same CLAIM_ID, dependent ABI/owner facts, or shared renderer substrate;
3. if relevant drift exists, set `DRIFT_RECONCILE` and reconcile before further promotion;
4. do not blindly rebase semantic conclusions onto a newer main.

Governance-only/non-overlapping drift may be acknowledged explicitly as `MAIN_DRIFT_ACK`.

Once a COLD branch has unique commits, do not automatically move its ref to follow main.
