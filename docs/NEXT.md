# BF3VR — NEXT

Updated: 2026-08-24 after importing post-handoff evidence through `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`.

## STATUS
**ACTIVE — COLD/PASSIVE RESUME.**

## CURRENT GATE
**NATIVE EYE BOUNDARY PROVENANCE**

The two-key causal oracle already showed that the native BF3/VU renderer enters LEFT and RIGHT eye states inside the same Present interval when BOTH gates are open:
1. Frostbite runtime `DxDisplaySettings.stereoEnable=true`;
2. NvAPI `IsActivated=true` gate.

Primary missing fact is now:

> Which exact caller chain and render-target/resource identity corresponds to native LEFT and RIGHT output at `EYE_BOUNDARY`, and can those two exact outputs be correlated to one simulation/center-pose generation?

## FIVE-LINE PREFLIGHT FOR ANY FUTURE LIVE
MISSING FACT: exact native L/R caller chain + resource/RT identity at same-Present `EYE_BOUNDARY`.
WHY NOT COLD: only after all preserved Aug 16-18 Bloodhound/Autopsy/Two-Key artifacts are exhausted and no existing boundary provenance is found.
PASS: stable LEFT/RIGHT boundary events map to two reproducible resource/RT identities and one same-frame/center-pose generation.
FAIL: eye-state transitions occur but no stable image-bearing L/R resources can be identified, or correlation proves incompatible simulation timing.
BASELINE MUST HOLD: Two-Key phase C reproduces same-Present L/R scheduling; A/B controls remain inactive; original settings restore cleanly.

## NEXT 1 — COLD HARVEST FIRST
Do **not** build a new analyzer yet.

Mine preserved evidence for:
- `BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260818_033428.zip`
- `...20260817_195110.zip`
- `...171519.zip`
- `...162841.zip`
- `...154628.zip`
- `...055341.zip`
- `BF3VR_BLOODHOUND_RENDERVIEW_DEPTH_ORACLE_V110_RESULT_20260816_205303.zip`
- native-stereo gate V0.6.1 results
- `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`
- `STATIC_RENDERER_PROOF_v1.2.0.md`
- `RENDERVIEW_VERIFIED_LAYOUT_v1.2.txt`
- `RENDERER_ABI_CLOSURE_v1.2.0_MANIFEST.json`

Harvest only evidence relevant to:
- `EYE_BOUNDARY` call stacks / return addresses;
- `NvAPI_Stereo_SetActiveEye` caller provenance;
- `OMSetRenderTargets` / RTV / resource pointer transitions around L/R boundaries;
- resource dimensions / formats / sample counts;
- full-size RT identity frequency;
- frame / Present / draw ranges per eye;
- RenderView / GameRenderViewParams object identity if available;
- center camera / simulation generation correlation.

If COLD evidence already identifies both native eye surfaces and provenance, **STOP PATH** on new runtime instrumentation and move directly to bridge integration.

## NEXT 2 — ONLY IF COLD DOES NOT CLOSE THE GATE
One passive runtime experiment only: **NATIVE EYE BOUNDARY PROVENANCE OBSERVER**.

No camera mutation. No projection mutation. No depth reprojection. No weapon/controller change. No OpenXR required for the provenance phase.

At each native `SetActiveEye` transition capture a bounded window of:
- Present index;
- eye L/R;
- caller return address + short stack;
- current RTV/DSV/resource identity;
- dimensions/format/samples;
- viewport;
- first/last draw serial for the eye interval;
- current RenderView/GameRenderViewParams pointer candidates if safely available;
- engine/CameraEntity generation or equivalent center-pose sequence when available.

Require A/B/C causal phases again so the eye boundary is compared against controls.

## NEXT 3 — ON BOUNDARY PASS
Freeze the native scheduler result and build the smallest bridge:

`BF3 native LEFT surface -> existing x86 shared-GPU transport -> XR LEFT`

`BF3 native RIGHT surface -> existing x86 shared-GPU transport -> XR RIGHT`

Use the already-proven x86->x64/OpenXR infrastructure. Do not rebuild OpenXR transport.

Acceptance:
- exact native L maps to XR L;
- exact native R maps to XR R;
- same Present / same center simulation-pose generation;
- stable distinct geometry;
- no adjacent-frame AER;
- settings restore;
- monitor path remains sane.

## NEXT 4 — AFTER NATIVE L/R REACH OPENXR
Only then integrate:
1. CameraEntity body-follow + HMD center pose;
2. Quest asymmetric eye projection policy if native projection needs mapping/override;
3. deferred/shadow regression;
4. viewmodel/weapon policy;
5. right-controller aim / ballistics;
6. stability + installer.

## FALLBACK
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d`.

Depth reprojection remains a preserved fallback, not the primary gate, because the later Two-Key result provides a stronger native same-Present renderer candidate.

## DO NOT REPEAT
- AER frame N / N+1 as final stereo;
- broad F-key tuning;
- CameraEntity rediscovery;
- `+0x2A3020` full RenderView hypothesis;
- server-PDB byte transfer;
- View-only matrix surgery;
- another broad Total Recon before boundary evidence is exhausted;
- new depth transport before native boundary path is tested to completion.
