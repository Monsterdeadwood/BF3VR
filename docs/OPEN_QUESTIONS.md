# BF3VR — OPEN QUESTIONS

Updated: 2026-08-27. Project is **ACTIVE — COLD RESULT RECOVERY**.

Questions are ordered by information gain and existing evidence availability.

## Q1 — What did V50 actually do?
Recover actual payload of `BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip`.

Need exact answers from `FULLVR_STATUS`, native/XR logs and eye captures:
- did v5 really render two geometry eyes or fall back;
- exact L/R source/resource path;
- same simulation/tracking generation or not;
- actual binocular visual quality;
- whether absolute Right Touch / `weaponTransform` ownership became physical visible-weapon ownership.

Package name is not proof.

## Q2 — What exact caller/owner owns native EYE_BOUNDARY?
Two-Key proves same-Present L/R eye-state transitions under the full gate. Existing post-Two-Key boundary/output/ABI results must be read before any new observer is built.

## Q3 — Which exact RTV/texture resources are native LEFT and RIGHT outputs?
Need reproducible identity:
- RTV/resource pointer lineage;
- dimensions / DXGI format / samples;
- viewport;
- full-size/main-view classification;
- draw interval;
- stable or alternating ownership.

## Q4 — Do native L/R outputs share one simulation/tracking generation?
Same Present is necessary but final acceptance still requires one compatible simulation/camera/HMD generation, not AER-style temporal mismatch.

## Q5 — Can exact native L/R outputs feed the already-proven OpenXR bridge directly?
Preferred integration is **source substitution**, not rebuilding transport/compositor architecture.

## Q6 — What did late v1.24 true-stereo / INVVP / causal-force runs already close?
Recover actual verdicts and eye captures before new projection/deferred/shadow work.

## Q7 — Does native projection match Quest eye FOV/asymmetry closely enough?
Only evaluate after exact native eye outputs are identified. If correction is required, choose the smallest native/engine projection policy; do not reopen broad View-only matrix surgery.

## Q8 — What is the retail runtime identity of reverse-SDK RenderView structures?
JetSpeedBF3 lineage suggests RenderViewDesc stereo separation/convergence at `+0x64/+0x68`, RenderView matrices around `+0x200..+0x440`, candidate size `0x480`. Runtime object identity is required before mutation.

## Q9 — What is final physical weapon/viewmodel ownership?
V42/V431 prove controller pose/actions and engine-aim plumbing. V431 proves stable viewmodel offset write/readback, but its postmortem explicitly falsifies interpreting that as physical Right Touch placement.

v5 attempted absolute controller position plus `SoldierWeaponsComponent.weaponTransform`; actual RESULT verdict is pending.

## Q10 — Does AimDir + UseExternalAimDir control projectile direction end-to-end?
Strong candidate only. Final ballistics proof remains downstream of renderer/native-eye closure.

## Q11 — What are the true modules/RVAs behind historical `+0x2A...` labels?
Any reuse requires mapped module path, allocation base, SizeOfImage, PE timestamp and true RVA. Blind current-file reuse is unsafe.

## Q12 — When should depth reprojection be reopened?
Only as fallback/integration technology. V431 visually falsifies one-center-frame depth reprojection as final normal VR because of disocclusion. Preserve it only if native geometry output cannot be integrated.

Fallback package:
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d`.
