RESEARCH_DOC_CLASS: CONVERGENCE
EVIDENCE_ID: BF3-EV-R1-PHYSICAL-ORIGIN-CONVERGENCE-20260830
CLAIM_ID: BF3-R1-PHYSICAL-EYE-ORIGIN-SEAM

# BF3VR R1 — PHYSICAL EYE-ORIGIN RECONCILIATION — 2026-08-30

Purpose: narrow the already-cold R1 optics question without changing runtime code or authorizing LIVE.

## Closed by recovered target evidence

1. The native Two-Key scheduler remains the causal same-Present LEFT/RIGHT baseline.
2. Complete FP16 HDR LEFT/RIGHT world checkpoints are proven.
3. Legacy native LEFT/RIGHT divergence is already present before late postprocessing. `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260828_012009.zip` produced five same-Present normal/G-buffer pairs with horizontal translations 40.25–40.91 px, mean about 40.58 px, sigma about 0.21 px. The observed width-domain offset closely matches the legacy runtime settings calculation `2560 * 0.032 * 0.50 = 40.96 px`.
4. The earlier P7798 pair measured approximately the same 39–41 px shift across very different scene depths, with low residual after one global translation. This rejects treating the legacy native optics alone as Quest-correct physical 1/Z binocular geometry.
5. Preserved exact-retail/VU Bloodhound analysis of `BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260818_033428.zip` identifies a setupViews-like two-view construction path with approximately 0x1100-byte WorldViewDesc records, opposite `stereoSeparation` values and shared convergence feeding per-eye projection construction. This is strong target structural evidence for native per-eye projection divergence; exact PDB-to-retail symbol transfer is not claimed.
6. Independent public BF3 reverse-SDK layout maps `RenderView::updateMatrices` to `0x006C3A90`; preserved retail root analysis independently calls `0x006C3A90` on the RenderView-like object immediately before consuming the canonical projection/view-at-origin/view-projection matrix region. This is a strong target structural anchor for the dependent-matrix compiler.

## Deliberately NOT promoted

Open Beta PDB contains:

`fb::RenderView::setTransform(LinearTransform const&)` at beta RVA `0x0033C240`, length 228.

This is only a semantic actuator candidate. Current preserved corpus does not contain a direct `setupViews -> RenderView::setTransform` caller/xref, and the beta RVA must not be transferred to retail/VU.

Therefore these claims remain unproven:
- that native BF3 already applies a physical LEFT/RIGHT eye-origin translation;
- that LEFT and RIGHT RenderView transforms differ before matrix derivation;
- the exact retail/VU transform writer/caller to mutate;
- the exact OpenXR asymmetric-frustum insertion mechanism (`viewportOffset` versus projection product replacement);
- exact current/previous temporal propagation into ViewState.

## Narrowed ownership law

There must be exactly one owner of physical eye baseline. Do not add OpenXR `+/-IPD/2` on top of an unmeasured native physical translation.

Target architecture remains:

```text
ONE XrView pair / tracking generation
    -> CameraEntity center = BODY * HMD_CENTER
    -> native setupViews fan-out
    -> per-eye RenderView semantic records
    -> ONE physical eye-baseline owner
    -> exact OpenXR asymmetric projection
    -> Frostbite updateMatrices / createViewStates
    -> native deferred / lighting / effects
    -> proven FP16 HDR LEFT / RIGHT
    -> OpenXR
```

## Current first missing edge

`COLD close exact retail/VU physical eye-origin actuator after native eye fan-out and before dependent matrix/view-state derivation`

The broad question "where does per-eye RenderView/projection divergence exist?" is closed strongly enough for R1. The first unresolved edge is now the physical eye-origin writer/caller and its temporal/dependent-state closure.

No LIVE is authorized by this convergence.
