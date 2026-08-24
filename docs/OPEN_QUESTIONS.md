# BF3VR — OPEN QUESTIONS

Updated: 2026-08-24. Project is **ACTIVE — COLD/PASSIVE RESUME**.

## Q1 — What exact caller chain owns native `EYE_BOUNDARY`?
The Two-Key result proves same-Present L/R eye-state transitions under the full gate, but the exact retail/VU caller/stack provenance around `SetActiveEye` still needs closure.

First search preserved Aug 16-18 result archives before creating a new observer.

## Q2 — Which exact RTV/texture resources are the native LEFT and RIGHT image outputs?
Need reproducible identity around each native eye interval:
- resource/RTV pointer lineage
- dimensions
- DXGI format
- MSAA/sample count
- viewport
- full-size/main-view classification
- draw interval.

Eye-state labels alone are not enough to call the images captured.

## Q3 — Do native L/R intervals share one simulation/render and center-pose generation?
Same Present is a major improvement over AER, but final acceptance still requires one center simulation/HMD pose generation across both image-bearing native eye outputs.

## Q4 — Can the exact native L/R surfaces be fed into the existing OpenXR bridge without rebuilding transport?
Existing x86->x64 shared GPU/OpenXR infrastructure is already proven. The desired integration is source substitution, not a new compositor architecture.

## Q5 — Does the native path produce acceptable Quest eye projection/FOV directly?
Only after exact L/R surface capture. If native projection does not match Quest asymmetric FOV, determine the smallest engine/native projection policy without reopening broad matrix surgery.

## Q6 — What is the retail runtime identity of the reverse-SDK RenderView layout?
JetSpeedBF3 lineage suggests:
- RenderViewDesc stereo separation/convergence at `+0x64/+0x68`;
- RenderView matrix block and size `0x480`;
- GameRenderViewParams current/previous views at `+0x000/+0x480`.

Need runtime object identity before using these as mutable retail fields.

## Q7 — What is the final weapon/viewmodel ownership and stereo policy?
World and weapon projection families differ. `Client:UpdateFirstPersonTransform` is not the proven visible weapon owner. Keep this downstream of native world-eye integration.

## Q8 — Does `AimDir + UseExternalAimDir` control final projectile direction end-to-end?
Strong candidate only. Controller transport exists, but final ballistics/visible weapon proof remains downstream.

## Q9 — What are the true modules/RVAs behind historical `+0x2A...` runtime labels?
Blind current-file RVA reuse remains unsafe. Any causal reuse needs mapped module identity, allocation base, SizeOfImage, PE timestamp and true RVA.

## Q10 — When should depth reprojection be reopened?
Only if native L/R resource capture is falsified, unusable, or clearly more expensive than the preserved fallback.

Fallback package:
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d`.

## Q11 — Is there a later boundary/provenance result already hidden in preserved Bloodhound archives?
The corpus records FULL AUTOPSY results through `20260818_033428` and multiple native-stereo/depth-oracle result families. This is the immediate COLD question. If those files already contain EYE_BOUNDARY caller/resource evidence, do not repeat runtime work.
