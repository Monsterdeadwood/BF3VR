# BF3VR — CORPUS MANIFEST

Updated: 2026-08-24.

Project status: **FROZEN / STOPPED**.

## Primary preserved handoff
`BF3VR_MASTER_HANDOFF_FULL_20260816.md`

Verified library identity during this sync:
- size: `20,979,007` bytes
- rendered lines: `335,611`
- SHA256: `8F70FD7389BFB86169308AC2ADBCFA769218D47714497F83845DB1D9BCF90D85`

Role:
- consolidated historical BF3VR research/corpus;
- normalized engineering model in sections 0–25;
- appendices preserve code snapshots, result/log excerpts, tables, VRO material, PDB symbol dictionaries, old dossiers and branch ancestry;
- historical appendix comments can contradict later findings, so normalized top sections take precedence.

The 20 MB monolithic handoff is intentionally not duplicated wholesale into ordinary Git history. Its active engineering truth is now decomposed into:
- `docs/STATE.md`
- `docs/SYNC.md`
- `docs/PROVEN.md`
- `docs/FALSIFIED.md`
- `docs/NEXT.md`
- `docs/EXPERIMENTS.md`
- `docs/OPEN_QUESTIONS.md`
- `docs/ENVIRONMENT.md`
- `docs/GATES.md`
- `research/RESULT_INDEX.md`
- `research/HIGH_VALUE_TARGETS.md`
- `tools/TOOL_INDEX.md`
- `runtime/BASELINE.md`

## Important preserved families
- VeniceEXT CameraEntity / body-follow / 6DoF experiments
- native MVP GPU/OpenXR transport
- true two-eye OpenXR projection
- D3D11 camera packet + downstream inverse-VP discovery
- AER / coherence / pair-pose latch families
- OpenXR x64 visibility/bootstrap and game-feed takeover work
- NVAPI boot-gate experiments
- controller external-aim branch
- beta/PDB/reflection archaeology
- retail static / D3D11 constant-buffer census
- Porous / Total Recon / Bloodhound / Observatory infrastructure
- v2.2 / v2.3 typed depth-transport line

## Historical beta/source lineage
High-value build labels preserved for candidate generation:
- Jul 13 2011 PC build `749691`
- Jul 27 2011 PC build `760867`
- Aug 8 2011 PS3 DevKit build `773908`
- Sep 22 2011 Open Beta build `862700`

Open Beta server PDB remains a names/signatures dictionary. Its renderer function bodies are frequently stubs and are not a valid byte-transfer source for retail hooks.

## Resume authority
1. `docs/SYNC.md`
2. `docs/STATE.md`
3. `docs/NEXT.md`
4. `docs/PROVEN.md` / `docs/FALSIFIED.md`
5. `research/RESULT_INDEX.md`
6. `research/HIGH_VALUE_TARGETS.md`
7. exact evidence in the master handoff / original result ZIPs
8. donor/source inference only after the above

## Freeze rule
Do not create a new broad LIVE/analyzer merely because the corpus is large. Exact resume target is the v2.3.4 typed depth-transport experiment unless newer preserved evidence is found first.
