# BF3VR R1 — physical eye-origin recovery COLD v1.0.0

This experiment does **not** create new renderer/runtime evidence. It recovers instruction-level provenance from the already-executed artifact:

`BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260818_033428.zip`

Current claim: `BF3-R1-PHYSICAL-EYE-ORIGIN-SEAM`.

## Primary fact

Recover the exact retail/VU writer/caller that owns physical LEFT/RIGHT `RenderViewDesc.transform` after native eye fan-out and before dependent `RenderView::updateMatrices`, or prove that the old RESULT does not contain sufficient provenance to identify that edge.

Already closed and intentionally not re-investigated:

- same-Present native LEFT/RIGHT scheduling;
- native per-eye `WorldViewDesc` / `RenderView` construction;
- legacy `stereoSeparation` / `stereoConvergence` projection divergence;
- complete FP16 HDR LEFT/RIGHT checkpoints;
- current/previous `RenderView` storage inside the preserved retail root-ingest path.

## Run

Double-click:

`BF3VR_R1_RECOVER_033428_ORIGIN_ONECLICK.bat`

The wrapper searches known BF3/Bloodhound locations for the exact archive. You can also drag the exact `033428.zip` onto the BAT or pass its full path as argument 1.

Historical evidence fixes archive identity to:

- exact filename above;
- exact size `102119286` bytes.

No expected SHA256 survived in the accessible corpus, so the tool records the observed SHA256 rather than inventing one. If a SHA sidecar exists next to the archive, it is copied into the result.

## Output

A small ZIP is created under `RESULTS/` with:

- `SUMMARY_FIRST.md`
- `ARCHIVE_IDENTITY.txt`
- `ARCHIVE_CANDIDATES.tsv`
- `FILE_INDEX.tsv`
- `NESTED_ARCHIVES.tsv`
- `MATCHES.tsv`
- `CRITICAL_COUNTS.tsv`
- `CONTEXTS/`
- small complete matched text files in `MATCHED_FILES/`
- hashes of selected binary/Ghidra candidates in `BINARY_CANDIDATES.tsv`
- `RUN.log`

The search is deliberately concentrated around:

`0x1018E70 / setupViews`, `0x6BC150`, `0x006C3A90 / updateMatrices`, beta semantic candidate `0x0033C240 / setTransform`, `RenderViewDesc`, `WorldViewDesc`, `LinearTransform`, transform, `0x1100`, current/previous `0x480` blocks, and the preserved root-ingest region.

## Verdict law

`AUTOMATIC_SEMANTIC_VERDICT=WITHHELD` is intentional.

A keyword hit is not proof. Legacy `+/-stereoSeparation` projection writes are not proof of physical eye-origin ownership. Beta/PDB RVAs must not be transferred into retail.

PASS requires direct archived code/xref provenance for the physical transform writer/caller, or equally direct evidence that both eyes keep the same center transform and a later exact actuator owns physical eye translation.

FAIL/INCONCLUSIVE means the archived result lacks sufficient instruction-level provenance. It does **not** authorize a new LIVE experiment automatically.

## Baseline law

This tool is read-only with respect to BF3/VU. It never launches the game, injects code, builds a DLL, writes process memory, captures a new frame, or mutates renderer state.
