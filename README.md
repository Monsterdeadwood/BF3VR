# BF3VR

VR research archive for **Battlefield 3 / Frostbite 2 / Venice Unleashed / OpenXR**.

## Project status
**FROZEN / STOPPED.**

BF3VR is intentionally not an active research lane. The repository now preserves the deeper 2026-08-16 master handoff state rather than the earlier generic stereo snapshot.

## Critical recovered fact
The project had already moved beyond “find camera / get BF3 into OpenXR / make two eye images.”

At freeze time the exact unresolved architecture was:

> export one immutable BF3 center COLOR + full-resolution DEPTH package from x86 to XR64, then synthesize both eyes from that same frame instead of alternating game frames.

Latest executed branch: `v2.3.3 XR64 BUILD FIX` — build/XR infrastructure PASS, depth hypothesis NOT TESTED because the runner blocked the graphical VU client on server-log/Zeus readiness.

Exact prepared successor: `v2.3.4 SERVER NONBLOCK FIX` — runner-only change, UNRUN in the master handoff.

## Start here if resuming
1. `docs/SYNC.md` — canonical frozen cross-branch handoff + master provenance
2. `docs/STATE.md` — current engineering state
3. `docs/NEXT.md` — exact v2.3.4 resume contract and gate decision tree
4. `docs/PROVEN.md` — established camera/GPU/OpenXR/CB/deferred facts
5. `docs/FALSIFIED.md` — dead paths that must not be repeated
6. `docs/EXPERIMENTS.md` — causal chronology from Camera Probe through v2.3.4
7. `docs/OPEN_QUESTIONS.md` — unresolved questions, sequenced by gate
8. `docs/ENVIRONMENT.md` — versions, paths, lab layout and identity rules
9. `docs/GATES.md` — preserved gate ladder
10. `research/RESULT_INDEX.md` — artifact/result ledger
11. `research/HIGH_VALUE_TARGETS.md` — offsets, packet layout, architecture dictionary
12. `research/CORPUS_MANIFEST.md` — deep handoff provenance
13. `runtime/BASELINE.md` — frozen runtime contract
14. `tools/TOOL_INDEX.md` — historical tools/packages and verdicts

## Deep archive authority
`BF3VR_MASTER_HANDOFF_FULL_20260816.md`
- 20,979,007 bytes
- 335,611 lines
- SHA256 `8F70FD7389BFB86169308AC2ADBCFA769218D47714497F83845DB1D9BCF90D85`

The giant handoff is not copied wholesale into Git history; its normalized active knowledge is decomposed across the files above.

## Do not rediscover
- CameraEntityData / TakeControl engine camera
- body-follow + HMD 6DoF
- x86 D3D11 -> x64 -> OpenXR GPU color transport
- true two-eye OpenXR projection capability
- main 0x160 / 352-byte camera packet
- downstream PS/VS/CS inverse-VP camera families

## Do not repeat
- alternating eye frames as final stereo
- `+0x2A3020` as full RenderView reentry
- View-only camera surgery
- dedicated-server PDB renderer byte transfer
- old F-key tuning loops
- post-start NVAPI toggle as primary scheduler solution
- TOTAL RECON as a broad active path
- blocking VU client launch on server diagnostics

## Resume rule
`STATE SYNC -> check for newer preserved RESULT -> verify exact v2.3.4 package -> run unchanged -> classify depth gates D3-D7 -> only then choose the next mutation`.

**PARALLELIZE EVIDENCE — SERIALIZE MUTATION.**
