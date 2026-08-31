# BF3VR — ACTIVE CLAIMS REGISTRY

CONTROL_PLANE_ONLY. This file records concurrency/branch ownership only. It is not evidence and cannot promote a claim.

## Active COLD lanes

| ROLE | CLAIM_ID | BRANCH | BASE_MAIN_SHA | COLD_HEAD | STATUS | PRIMARY FACT | SCOPE |
|---|---|---|---|---|---|---|---|
| R1 | `BF3-R1-TWOKEY-EYE-CAMERA-BRIDGE` | `cold/r1/consumed-camera-cb` | `a1a0ffc3e7fc52469404fbfcb37a6cb3c6d61a3d` | `a3e0777efdef95e45db3fdf9fd30b5651f7794f0` | `COLD_ACTIVE / DRIFT_RECONCILED` | bind native LEFT/RIGHT eyeEpoch to the concrete 0x160 camera-CB generation actually consumed by draws and locate first reproducible L/R matrix divergence | COLD_ONLY |
| R3 | UNASSIGNED | `cold/r3/render-graph` | `a1a0ffc3e7fc52469404fbfcb37a6cb3c6d61a3d` | `44856d69188234ac4b11aff2390c6956affa43b6` | `COLD_ACTIVE / MAIN_DRIFT_ACK` | reconstruct renderer ownership around the earliest native L/R optical divergence without promoting downstream 0x160 as the first split without proof | COLD_ONLY |

## Reconciled drift
Promotion #18 corrected active-eye evidence provenance on accepted `main`. R1 reconciled that semantic drift in `docs/COLD/R1_MAIN_DRIFT_RECONCILE_20260831.md`; R3 acknowledged the shared-substrate evidence correction in `docs/COLD/R3_MAIN_DRIFT_ACK_20260831.md`.

Neither COLD ref was fast-forwarded. Their pinned base remains preserved and their unique reconciliation commits make the branch divergence explicit.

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
