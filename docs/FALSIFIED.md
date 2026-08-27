# BF3VR — FALSIFIED / CLOSED / STOPPED

Updated: 2026-08-27 after direct recovery of V42/V43/V431 result content and `V431_FAILURE_POSTMORTEM.txt`. Reopen a path only with materially new independent evidence.

## Single-center-frame color+depth reprojection as final normal VR
**FALSIFIED by V431 visual evidence.**

V42 and V431 successfully ran the plumbing model:
`ONE BF3 CENTER SIMULATION TICK -> CORRECTED UNION COLOR+DEPTH -> GUARDED TWO-EYE OPENXR REPROJECTION`.

V431 had OpenXR, camera, depth, same-tick reprojection, temporal/projection closure and controller/head telemetry all live. Nevertheless the saved XR eye captures and subsequent postmortem showed foreground/disocclusion tearing.

Root architectural reason: one center color+depth image cannot reconstruct geometry that is hidden from the center view but visible to one physical eye.

The v5 lineage explicitly retired the depth-warp renderer for this reason.

**STOP:** do not present V42/V431 depth reprojection as “normal VR” or true native dual geometry. Retain it only as demonstrated transport/integration/fallback technology.

## v4.3.1 weapon offset write/readback as proof of physical Right Touch placement
**FALSIFIED.**

V431 proved a stable BF3 first-person weapon-offset write/readback path and stable Right Touch/aim telemetry. But its architecture used flat-game baseline offset plus controller delta. The preserved postmortem explicitly states that this does not place the weapon at the physical Right Touch pose.

The v5 design therefore changed to absolute controller position and attempted `SoldierWeaponsComponent.weaponTransform` world-transform ownership.

**STOP:** do not promote V431 offset stability into Touch-owned visible weapon ownership. That ownership remains open until independently proven.

## V43 as a renderer-negative result
**FALSIFIED interpretation.**

`BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip` was `PARTIAL` because the D3D11 observer failed to enable the Draw hook (`MH_EnableHook ... failed=9`) and aborted observer installation.

OpenXR, target swapchain, head/controller/aim/viewmodel telemetry were alive.

Therefore V43 is an infrastructure regression, not evidence that V42/V431 camera/depth/OpenXR architecture was impossible.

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

Nuance: this does **not** falsify Frostbite native stereo architecture itself. The later Two-Key experiment shows that Frostbite runtime stereo enablement plus an activated NV stereo gate together do wake the native same-Present eye scheduler.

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

## Weapon/controller polish before renderer closure
**STOPPED sequencing path.** Controller/aim transport may be harvested passively, but physical Touch-owned weapon work must not displace the current native-eye/output ownership gate.

## Duplicate native-eye/output/ABI observer work
**STOPPED while existing results remain unread.**

Existing artifacts already include:
- native eye boundary result;
- render-owner ABI results;
- native eye output capture;
- native eye pair-capture lineage.

Do not rebuild equivalent probes until those exact existing results are recovered and shown to leave a specific missing fact.
