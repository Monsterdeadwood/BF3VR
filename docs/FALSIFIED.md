# BF3VR — FALSIFIED / CLOSED / STOPPED

Updated: 2026-08-24 from the normalized master handoff. Reopen a path only with materially new independent evidence.

## Alternating-eye-across-frames as final renderer
**FALSIFIED.** AER can make different L/R geometry, but measured pairs can belong to different game frames and different HMD poses. Example preserved evidence: LEFT poseSeq 3998 vs RIGHT poseSeq 4246. User-visible result included flicker, temporal tearing and divergent weapon poses.

Dead-end statement:
`LEFT_ON_FRAME_N / RIGHT_ON_FRAME_N+1` is not coherent stereo.

Retain only the proof that per-eye geometry can reach OpenXR.

## `+0x2A3020` as full RenderView reentry
**FALSIFIED.** Reentry produced stretched/deferred-looking incomplete geometry, consistent with an internal/subpass boundary rather than a full second world render.

Do not return to `+0x2A3020` as “almost the second eye.”

## Patch only the main View matrix
**CLOSED as final design.** The main 0x160 camera packet and downstream inverse-VP families require coherent V/P/VP/rotation-only-VP/camera-position state. View-only eye surgery can leave sky, deferred lighting and shadows on a different camera.

## `Client:UpdateFirstPersonTransform` as visible weapon owner
**DISPROVEN / WEAK.** Large artificial `+0.75m` X/Z and `+45°` Y changes reached the hook but did not move the visible weapon/viewmodel as predicted. Do not use it as the primary final weapon owner without new evidence.

## Open Beta dedicated-server PDB body transfer to retail renderer
**DEAD END.** DIA symbol extraction is useful, but many renderer bodies in the server binary are stubs/stripped, e.g. tiny bodies for `WorldRenderModule::draw`, stereo setters and related functions. Early byte anchors also contained absolute addresses, generic instruction sequences and padding. Runtime transfer produced zero safe targets.

Keep the PDB as a names/signatures/architecture dictionary. Do not use server renderer bytes as retail hook signatures.

## Direct shared `R24G8_TYPELESS` depth path
**FAILED IN THE TESTED v2.2 PATH.** Shared creation at 2560x1440 returned `E_INVALIDARG`. Do not repeat the exact direct-typeless-share design. This does not establish the universal statement that typeless resources can never be shared on any D3D11.1/driver path.

## Post-start NVAPI enable toggle as sufficient stereo scheduler control
**FALSIFIED in the tested oracle.** BF3/VU queried stereo enable during startup and post-start toggle did not change the observed schedule.

Nuance: this does **not** falsify Frostbite native stereo architecture itself, because Frostbite-side `StereoEnable` remained false in the historical boot-gate test.

## Old F-key tuning family as final calibration strategy
**CLOSED.** Pairlock/eye-only variants and F2-F10 tuning did not produce an accepted coherent final image. Do not repeat them without a new concrete renderer target.

## Double application of HMD rotation
**REJECTED integration model.** HMD/body rotation needs one authoritative camera application point; native/per-eye stage should not apply a second full head rotation.

## TOTAL RECON as primary active path
**STOPPED / ARCHIVE.** It produced useful corpus and passive counters but repeatedly introduced infrastructure failures before the renderer question was reached. Reuse narrow evidence components only when they directly reduce distance to the current gate.

## Blocking VU client launch on server-log / Zeus readiness
**FALSIFIED orchestration policy.** v2.3.3 never launched the client because a fresh server log stayed 0 bytes. Server readiness is telemetry, not a hard client-launch gate.

## Fragile PowerShell regex one-liners inside delayed-expansion BAT
**CLOSED as critical preflight style.** In v2.3.1, CMD delayed expansion damaged `!` inside a regex lookbehind and broke PowerShell parsing. Prefer literal `findstr`, Python checks, and BAT files without BOM where cmd compatibility matters.

## Weapon/controller work before renderer/depth closure
**STOPPED sequencing path.** Controller/aim work is downstream of stereo/depth transport. Do not consume active render-gate budget on weapon polish first.
