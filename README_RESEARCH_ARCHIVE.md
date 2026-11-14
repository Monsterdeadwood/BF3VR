# BF3VR

VR research project for **Battlefield 3 / Frostbite 2 / Venice Unleashed / OpenXR**.

## Project status
**ACTIVE — COLD RESULT RECOVERY. Native same-Present path is primary.**

No new intrusive LIVE/BAT/DLL/oracle/probe/capture is justified yet because high-value existing result artifacts remain unread.

## Strongest current causal renderer anchor
`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`

The Two-Key oracle showed that BF3/VU enters LEFT and RIGHT native eye states **inside the same Present interval** only when both runtime gates are open:
- Frostbite `DxDisplaySettings.stereoEnable=true`
- NvAPI `IsActivated=true`

With only engine stereo enabled, eye switches remained 0/0 and render work stayed ~1x control. With both gates open, L/R states were 4079/4079, opposite-eye same-Present transitions were 7750, and draws/depth-clears/full-size RT work approached ~2x control.

**Accepted meaning:** native same-Present dual-eye scheduling is causally proven in the tested runtime. Exact L/R image-resource ownership and final OpenXR presentation remain separate facts.

## Newly recovered FULL-VR results

### V42 — integration works, but it is depth reprojection
`BF3VR_FULL_VR_V42_RESULT_20260817_004216.zip`

The actual status reports OpenXR, target swapchain, center camera/depth, visible VR, same-tick depth stereo, projection/temporal closure, Right Touch actions/pose and engine aim live.

But the RESULT itself defines the renderer as one BF3 center simulation frame plus color+depth reprojection into two OpenXR eyes. Native dual-geometry reentry was not used.

**Use V42 as plumbing/integration proof, not true second-eye geometry proof.**

### V43 — PARTIAL infrastructure regression
`BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip`

OpenXR and controller/head/aim/viewmodel paths were alive, but the D3D11 observer failed to enable its Draw hook (`failed=9`) and aborted before center/depth/visual closure.

**Do not treat V43 as a renderer-negative result.**

### V431 — full plumbing live, depth-warp final architecture rejected
`BF3VR_FULL_VR_V431_RESULT_20260817_011423.zip`

All major center/depth/OpenXR/controller/head status fields were green. However the saved XR eye output and preserved `V431_FAILURE_POSTMORTEM.txt` show foreground/disocclusion tearing: one center color+depth image cannot reconstruct geometry hidden from the center view but visible to a physical eye.

The v5 lineage explicitly retired this depth-warp renderer.

Also, v4.3.1 weapon-offset write/readback does not prove physical Right Touch weapon placement.

### V50 — actual RESULT exists, verdict remains UNKNOWN
`BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip`

Corpus inventory confirms its result tree contains native/XR logs, `FULLVR_STATUS.txt`, VU logs, source snapshot and `XR_EYE_CAPTURES`, but the currently accessible Library evidence does not expose the payload content itself.

**Do not infer success from the package name `REAL_GEOMETRY_STEREO_RIGHT_HAND`.**

## Existing post-Two-Key native-eye continuation
Do not rebuild this work before reading it. Existing result lineage includes:
- `BF3VR_NATIVE_EYE_BOUNDARY_RESULT_20260818_031311`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_034635.zip`
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260818_040514.zip`
- `BF3VR_NATIVE_EYE_PAIR_CAPTURE_v0.3.1_PATCH_WINDOWS_SAFE`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_133837.zip`

The output-capture tree is confirmed to contain `EYE_OUTPUT_NATIVE.log`, `SUMMARY_FIRST.txt`, scheduler source, VEXT logs and capture evidence.

## Late v1.24 results also remain to classify
Existing actual result families include:
- `BF3VR_NATIVE_MVP_RESULT_V124_TRUE_STEREO_SHADOW_SAFE_run_v124_true_stereo_20260817_164231.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_INVVP_CLOSURE_20260817_172925.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_CAUSAL_FORCE_20260817_183956.zip`

Their final eye-capture/projection/deferred verdicts must be recovered before creating replacement experiments.

## Current architecture ranking
1. **Two-Key native same-Present scheduler + existing native-eye/output/ABI continuation** — primary.
2. **V50 integrated real-geometry branch** — potentially important; verdict UNKNOWN until payload recovery.
3. **V42/V431 center-color+depth reprojection** — proven fallback/integration donor; visually falsified as final normal VR.
4. **Adjacent-frame AER** — diagnostic/capability proof only.

## Proven foundation — do not rebuild
- BF3/VU x86 D3D11 -> x64/OpenXR display transport works.
- Real BF3 frames reached Quest/OpenXR historically.
- CameraEntityData / TakeControl controls the actual BF3 camera.
- body-follow + HMD yaw/pitch/roll/XYZ works.
- head bone 45 hide works.
- true two-eye OpenXR projection infrastructure exists.
- main 0x160 / 352-byte camera packet and dependent matrix families were mapped.
- downstream inverse-VP/deferred camera families were identified.
- native same-Present dual-eye scheduler exists when both Two-Key gates are open.
- adjacent-frame AER is not coherent production stereo.
- `+0x2A3020` is not a full RenderView reentry.

## Current hard gate
**COLD RECOVER AND CLASSIFY:**
1. V50 actual RESULT payload and eye captures.
2. post-Two-Key native-eye boundary/output/pair/ABI result contents.
3. late v1.24 true-stereo/INVVP/causal-force verdicts and eye captures.
4. exact user-visible headset observations tied to those runs.

Only after this existing evidence is exhausted:
`SYNC -> recompute finalists -> define one missing PRIMARY FACT -> five-line PREFLIGHT -> decide whether LIVE is justified`.

## Preserved fallback
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`  
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d`.

Depth transport remains useful as fallback technology, but V431 proves that one-center-frame depth reprojection cannot be the final normal-VR renderer.

## Start here
1. `docs/STATE.md` — current truth
2. `docs/SYNC.md` — cross-branch checkpoint
3. `docs/NEXT.md` — exact remaining gate
4. `research/LATE_RESULT_RECOVERY_20260825.md` — detailed late-result classification
5. `docs/PROVEN.md` — accepted facts
6. `docs/FALSIFIED.md` — dead/rejected interpretations
7. `docs/EXPERIMENTS.md` — experiment provenance
8. `research/RESULT_INDEX.md` — result/artifact ledger
9. `research/HIGH_VALUE_TARGETS.md` — known offsets/structures
10. `docs/ENVIRONMENT.md` — paths/versions
11. `tools/TOOL_INDEX.md` — tool/package map

## Do not repeat
- another native-eye boundary/output/pair/ABI observer before reading the existing results;
- V42/V431 depth warp as a claimed final renderer;
- V431 weapon-offset readback as claimed physical Touch ownership;
- adjacent game-frame AER as final stereo;
- `+0x2A3020` as full RenderView;
- CameraEntity rediscovery;
- View-only matrix surgery;
- dedicated-server PDB renderer byte transfer;
- old F-key tuning loops;
- broad Total Recon while exact late RESULT payloads remain unread.

**PARALLELIZE EVIDENCE — SERIALIZE MUTATION.**
