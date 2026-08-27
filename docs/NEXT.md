# BF3VR — NEXT

Updated: 2026-08-27 after direct COLD recovery/classification of FULL-VR V42, V43 and V431.

## STATUS
**ACTIVE — COLD RESULT RECOVERY.**

## CURRENT GATE
**RECOVER THE REMAINING EXISTING NATIVE/REAL-GEOMETRY RESULTS BEFORE ANY NEW LIVE.**

V42/V43/V431 are no longer pending:
- V42 = working center-color+depth OpenXR integration + Right Touch/aim, not native geometry.
- V43 = PARTIAL due D3D11 observer-core hook failure, not renderer falsification.
- V431 = full plumbing live, but saved eye output/postmortem falsifies single-center depth warp as final normal VR and falsifies weapon-offset readback as physical Touch placement.

The highest-information unread evidence is now narrower.

## NEXT 1 — V50 RESULT PAYLOAD
Recover/read actual contents of:
`BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip`

Inventory already confirms the result tree contains native/XR logs, `FULLVR_STATUS.txt`, VU logs, source snapshot and `XR_EYE_CAPTURES`.

Questions to answer without launching the game:
- Did V50 really produce two geometry-rendered eye images, or did it fall back?
- What exact renderer method/resource path carried L and R?
- Were both eyes from one simulation/tracking contract?
- What did the saved eye captures show visually?
- Did absolute Right Touch / `weaponTransform` ownership actually become physical hand ownership?

Do not infer any answer from `REAL_GEOMETRY_STEREO_RIGHT_HAND` in the package name.

## NEXT 2 — POST-TWO-KEY NATIVE EYE / OUTPUT / ABI RESULTS
Recover detailed verdict/log content from the already-existing sequence:
- `BF3VR_NATIVE_EYE_BOUNDARY_RESULT_20260818_031311`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_034635.zip`
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260818_040514.zip`
- `BF3VR_NATIVE_EYE_PAIR_CAPTURE_v0.3.1_PATCH_WINDOWS_SAFE`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_133837.zip`

The output-capture tree is confirmed to contain `EYE_OUTPUT_NATIVE.log`, `SUMMARY_FIRST.txt`, scheduler source, VEXT logs and capture evidence.

Primary COLD questions:
- exact caller/owner at native eye boundary;
- exact L/R image-bearing resources;
- whether resource identities alternate or remain stable per eye;
- whether L and R belong to the same Present and same simulation/tracking contract;
- whether those native eye surfaces can be handed directly to the already-proven x86->x64 OpenXR transport.

**STOP:** no replacement boundary/output/pair/ABI probe until these are read.

## NEXT 3 — LATE v1.24 TRUE-STEREO / INVVP / CAUSAL-FORCE RESULTS
Recover actual verdicts and interpret saved eye captures for:
- `BF3VR_NATIVE_MVP_RESULT_V124_TRUE_STEREO_SHADOW_SAFE_run_v124_true_stereo_20260817_164231.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_INVVP_CLOSURE_20260817_172925.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_CAUSAL_FORCE_20260817_183956.zip`

Determine whether this branch already closed any projection/deferred/shadow facts that the Two-Key native line still needs.

## NEXT 4 — USER-VISIBLE OUTCOME RECONCILIATION
Tie headset observations to exact result timestamps wherever possible.

Counters are subordinate to actual binocular output. V431 demonstrates why: all major plumbing fields were green while eye captures still exposed a fundamental disocclusion defect.

## RECOMPUTED ARCHITECTURAL ORDER
1. **Two-Key native same-Present scheduler + existing native-eye/output/ABI continuation** — primary path.
2. **V50 integrated real-geometry branch** — potentially valuable, verdict UNKNOWN until actual result payload is recovered.
3. **V42/V431 depth reprojection** — fallback/integration donor only; final normal-VR architecture falsified.
4. **AER frame N/N+1** — diagnostic only.

## FIVE-LINE PREFLIGHT FOR ANY FUTURE LIVE
Do not fill this from assumptions. It remains intentionally blocked until the cold recovery above is exhausted.

MISSING FACT: PENDING remaining exact-result recovery.
WHY NOT COLD: currently false — high-value existing COLD RESULT artifacts remain unread.
PASS: not yet honestly definable.
FAIL: not yet honestly definable.
BASELINE MUST HOLD: Two-Key native same-Present scheduler proof, proven CameraEntity/OpenXR transport, and all newly recovered V42/V431 plumbing facts remain intact.

Because `WHY NOT COLD` is currently false, **no new LIVE/BAT/DLL/oracle/probe/capture is justified yet.**

## PRESERVED FALLBACK
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d`.

## DO NOT REPEAT
- V42/V431 single-center depth warp as a claimed final renderer;
- V431 weapon-offset readback as claimed physical Touch ownership;
- another native-eye boundary observer before reading the existing result;
- another output/pair capture before reading v0.3.x existing results;
- another render-owner ABI probe before reading v0.2.x results;
- AER frame N/N+1 as final stereo;
- broad F-key tuning;
- CameraEntity rediscovery;
- `+0x2A3020` full RenderView hypothesis;
- server-PDB renderer byte transfer;
- View-only matrix surgery;
- broad Total Recon while exact result payloads remain unread.
