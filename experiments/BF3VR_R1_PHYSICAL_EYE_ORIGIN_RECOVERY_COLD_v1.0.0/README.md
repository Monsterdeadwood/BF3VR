# BF3VR R1 — physical eye-origin recovery COLD v1.0.2 EVIDENCE-GRADED

This experiment does **not** create new renderer/runtime evidence. It recovers and grades provenance from the already-executed Bloodhound lineage.

Current claim: `BF3-R1-PHYSICAL-EYE-ORIGIN-SEAM`.

## Primary fact

Recover the exact retail/VU writer/caller that owns physical LEFT/RIGHT `RenderViewDesc.transform` after native eye fan-out and before dependent `RenderView::updateMatrices`, or prove that the preserved Bloodhound evidence does not contain sufficient provenance to identify that edge.

Already closed and intentionally not re-investigated:

- same-Present native LEFT/RIGHT scheduling;
- native per-eye `WorldViewDesc` / `RenderView` construction;
- legacy `stereoSeparation` / `stereoConvergence` projection divergence;
- complete FP16 HDR LEFT/RIGHT checkpoints;
- current/previous `RenderView` storage inside the preserved retail root-ingest path.

## Source order

The tool prefers the original static RUN before the packaged RESULT archive:

`RUN_FULL_AUTOPSY_V11_TURBO_20260817_053402`

Historical hard-resume evidence identified this exact RUN as the reusable static source and used the RESULT ZIP only when the RUN folder was gone.

The archive fallback retains exact identity guards:

- `BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260818_033428.zip`
- exact size `102119286` bytes.

No expected SHA256 survived in the accessible corpus, so the tool records observed SHA256 rather than inventing one.

## Evidence grading

Source order is **not** evidence grade.

Files are classified before interpretation:

1. `GENERATED_CANDIDATE`
   - path/name suggests generated xref, disassembly, decompile, call graph, symbol/function map, runtime trace, memory/snapshot, drcov/coverage, pointer graph, ancestor/engine map, or Ghidra output;
   - these are inspected first, but the class is only a review priority, not proof by itself.
2. `OTHER`
   - preserved material with no strong generated-evidence filename signal.
3. `REFERENCE_CONTEXT`
   - interpretation/reference material inspected last.

Two important demotions are deliberate:

- `*RENDERVIEW_VERIFIED_LAYOUT_v1.2.txt` is known to be produced from JetSpeedBF3 reverse-SDK layout. It is a structural dictionary, not retail proof.
- `STATIC_RENDERER_PROOF_v1.1.7.md` appears in both runner and result lineage. Its title alone therefore cannot promote any claim; it remains reference context unless it points to stronger raw provenance.

`GHIDRA_PROJECT_beta` is beta topology/candidate evidence unless a generated artifact independently ties it to exact retail/VU instruction provenance. Beta/PDB RVAs must never be transferred into retail.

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
- `GENERATED_CANDIDATES.tsv`
- `REFERENCE_CONTEXT.tsv`
- `REFERENCE_CONTEXT/`
- `FILE_INDEX.tsv`
- `NESTED_ARCHIVES.tsv`
- `MATCHES.tsv` with `evidence_class` on every hit
- `CRITICAL_COUNTS.tsv` split into generated / other / reference counts
- `CONTEXTS/`
- small complete matched text files in `MATCHED_FILES/`
- `BINARY_CANDIDATES.tsv` with evidence class
- archive candidate/SHA sidecar information when ZIP fallback is used
- `RUN.log`

Generated candidates are ranked by filename/path provenance so likely exact-retail/VU instruction/runtime artifacts appear before beta containers and generic maps.

The semantic search corridor remains concentrated around:

`0x1018E70 / setupViews`, `0x6BC150`, `0x006C3A90 / updateMatrices`, beta semantic candidate `0x0033C240 / setTransform`, `getActiveCameraTransform`, `buildRenderViewParams`, `createUpdateJob`, `createViewStates`, `setView`, `RenderViewDesc`, `WorldViewDesc`, `LinearTransform`, `m_transform`, `firstPersonTransform`, the current/previous `0x480` blocks and preserved root-ingest region.

## Verdict law

`AUTOMATIC_SEMANTIC_VERDICT=WITHHELD` is intentional.

A keyword hit is not proof. A generated-looking filename is not proof. A memo called `PROOF` is not proof. Legacy `+/-stereoSeparation` projection writes are not proof of physical eye-origin ownership.

PASS requires direct exact-retail/VU code/xref/disasm/decompile/memory/snapshot provenance for the physical transform writer/caller, or equally direct evidence that both eyes keep the same center transform and a later exact actuator owns physical eye translation.

FAIL/INCONCLUSIVE means the preserved evidence lacks sufficient instruction-level provenance. It does **not** authorize a new LIVE experiment automatically.

## Baseline law

This tool is read-only with respect to BF3/VU. It never launches the game, injects code, builds a DLL, writes process memory, captures a new frame, or mutates renderer state.
