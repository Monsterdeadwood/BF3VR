# BF3VR R1 — physical eye-origin recovery COLD v1.0.1 RUN-FIRST

This experiment does **not** create new renderer/runtime evidence. It recovers instruction-level provenance from the already-executed Bloodhound lineage.

Current claim: `BF3-R1-PHYSICAL-EYE-ORIGIN-SEAM`.

## Primary fact

Recover the exact retail/VU writer/caller that owns physical LEFT/RIGHT `RenderViewDesc.transform` after native eye fan-out and before dependent `RenderView::updateMatrices`, or prove that the preserved Bloodhound evidence does not contain sufficient provenance to identify that edge.

Already closed and intentionally not re-investigated:

- same-Present native LEFT/RIGHT scheduling;
- native per-eye `WorldViewDesc` / `RenderView` construction;
- legacy `stereoSeparation` / `stereoConvergence` projection divergence;
- complete FP16 HDR LEFT/RIGHT checkpoints;
- current/previous `RenderView` storage inside the preserved retail root-ingest path.

## Source priority

The tool now prefers the original static RUN before the packaged RESULT archive:

`RUN_FULL_AUTOPSY_V11_TURBO_20260817_053402`

Historical hard-resume evidence identified this exact RUN as the reusable static source and used the RESULT ZIP only when the RUN folder was gone.

RUN-first priority:

1. `STATIC_RENDERER_PROOF_v1.1.7.md`
2. `CORPUS/COLLECTED_KNOWLEDGE/*RENDERVIEW_VERIFIED_LAYOUT_v1.2.txt`
3. other small text/static outputs
4. `GHIDRA_PROJECT_beta` only as heavy candidate/topology fallback
5. exact `BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260818_033428.zip` if the static RUN is absent

The archive fallback retains exact identity guards:

- exact filename above;
- exact size `102119286` bytes.

No expected SHA256 survived in the accessible corpus, so the tool records observed SHA256 rather than inventing one.

## Run

Double-click:

`BF3VR_R1_RECOVER_033428_ORIGIN_ONECLICK.bat`

With no argument it searches known Bloodhound locations. You may also drag either:

- the exact static RUN folder; or
- the exact `033428.zip`

onto the BAT.

## Output

A small ZIP is created under `RESULTS/` with:

- `SUMMARY_FIRST.md`
- `SOURCE_IDENTITY.txt`
- `PRIORITY_FILES.tsv`
- `PRIORITY_PROOFS/`
- `FILE_INDEX.tsv`
- `NESTED_ARCHIVES.tsv`
- `MATCHES.tsv`
- `CRITICAL_COUNTS.tsv`
- `CONTEXTS/`
- small complete matched text files in `MATCHED_FILES/`
- hashes of selected binary/Ghidra candidates in `BINARY_CANDIDATES.tsv`
- archive candidate/SHA sidecar information when ZIP fallback is used
- `RUN.log`

The search remains concentrated around:

`0x1018E70 / setupViews`, `0x6BC150`, `0x006C3A90 / updateMatrices`, beta semantic candidate `0x0033C240 / setTransform`, `getActiveCameraTransform`, `buildRenderViewParams`, `createUpdateJob`, `createViewStates`, `setView`, `RenderViewDesc`, `WorldViewDesc`, `LinearTransform`, `m_transform`, `firstPersonTransform`, the current/previous `0x480` blocks and preserved root-ingest region.

## Verdict law

`AUTOMATIC_SEMANTIC_VERDICT=WITHHELD` is intentional.

A keyword hit is not proof. Legacy `+/-stereoSeparation` projection writes are not proof of physical eye-origin ownership. Beta/PDB RVAs must not be transferred into retail. The beta Ghidra project is useful for topology/candidate generation but is not exact-retail byte authority by itself.

PASS requires direct archived retail/VU code/xref provenance for the physical transform writer/caller, or equally direct evidence that both eyes keep the same center transform and a later exact actuator owns physical eye translation.

FAIL/INCONCLUSIVE means the preserved evidence lacks sufficient instruction-level provenance. It does **not** authorize a new LIVE experiment automatically.

## Baseline law

This tool is read-only with respect to BF3/VU. It never launches the game, injects code, builds a DLL, writes process memory, captures a new frame, or mutates renderer state.