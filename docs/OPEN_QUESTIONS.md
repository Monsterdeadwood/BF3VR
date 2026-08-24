# BF3VR — OPEN QUESTIONS

Updated: 2026-08-24. Project remains FROZEN; questions are preserved for exact resume.

## Q1 — Did v2.3.4 typed depth transport ever run after the 2026-08-16 handoff?
The master handoff records v2.3.4 as prepared/unrun. Before generating a new build, search preserved local/result archives for any later `BF3VR_V234_DEPTH_TRANSPORT_RESULT_*.zip` or equivalent evidence. If found, import its verdict first.

## Q2 — Which full-resolution DSV is the correct immutable center-frame scene depth source?
Only active if v2.3.4 reaches runtime and G3 fails. Do not broaden into a new renderer census unless the exact center-frame source remains unresolved.

## Q3 — Which typed shared carrier actually works on the target D3D11/driver path?
Prepared probe order:
1. `R32_FLOAT`
2. `R16_UNORM`
3. `R16_FLOAT`
4. `R8G8B8A8_UNORM`

Need actual `CheckFormatSupport` / CreateTexture2D HRESULT evidence. Float carriers use `LINEAR_Z`; UNORM fallback uses `RAW_ZN`.

## Q4 — Once depth crosses x86 -> XR64, what are the exact BF3 depth semantics?
Open only after G7 PASS. Resolve reverse-Z / raw Z / linear metric Z and matrix convention with numeric evidence from the same immutable frame.

## Q5 — Can two XR eyes synthesized from one center color+depth frame achieve acceptable near-geometry/disocclusion quality?
Open only after transport and depth semantics are proven. Expected remaining limits include holes, near objects, transparent particles and positional head motion.

## Q6 — What is the final weapon/viewmodel ownership and stereo policy?
World and weapon projection families differ. `Client:UpdateFirstPersonTransform` is not the proven visible weapon owner. Need a later owner/policy that preserves weapon scale/near/FOV independently from world-eye reconstruction.

## Q7 — Does `AimDir + UseExternalAimDir` control final projectile/weapon direction end-to-end?
Strong candidate only. Controller transport experiments do not prove final ballistics. Keep downstream of renderer/depth correctness.

## Q8 — Is Frostbite native stereo ever worth reopening?
PDB/reflection strongly supports native stereo architecture, but dedicated-server byte transfer is dead and the historical NVAPI boot-gate did not enable Frostbite-side `StereoEnable`. Reopen only if a concrete retail/static target appears that is cheaper/stronger than the depth path.

## Q9 — What are the true modules/RVAs behind historical `+0x2A...` runtime labels?
The small on-disk `vu.exe` makes blind RVA reuse unsafe. Any resumed causal patch must establish mapped image identity, allocation base, SizeOfImage, PE timestamp and true RVA first.

## Q10 — Is there a reproducible historical GOLDEN with good sky + stereo that was not promoted into the repo?
Old user-visible history includes variants where useful stereo and sky behavior existed separately or partially. No protected playable GOLDEN is currently canonical. Search the master corpus before declaring any old build a baseline.
