# BF3VR State

Updated: 2026-08-27 after direct recovery/classification of FULL-VR V42, V43 and V431 artifacts plus the preserved V431 visual failure postmortem.

## STATUS
**ACTIVE — COLD RESULT RECOVERY, NATIVE SAME-PRESENT PATH PRIMARY.**

No new LIVE/BAT/DLL/oracle/probe is justified yet. Existing post-Two-Key native-eye/ABI results, V50 RESULT contents and late v1.24 result verdicts remain unread and are higher-information than inventing a new experiment.

## STRONGEST CURRENT CAUSAL ANCHOR
**`BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`**

Three isolated phases established the two-key native scheduler condition:
- engine stereo OFF;
- engine stereo ON without forced NvAPI activation;
- engine stereo ON plus forced NvAPI `IsActivated=true`.

Full-gate result:
- `nvSetEyeL=4079`
- `nvSetEyeR=4079`
- `eyeOppositeSamePresent=7750`
- draws/present ~2.00x control
- clearDS/present ~2.00x
- full RT binds/present ~1.99x

**PROVEN:** the tested BF3/VU renderer enters a native same-Present dual-eye scheduler when both Frostbite stereo enablement and the activated NV stereo gate are present.

This is not yet proof of correct L/R image-resource ownership or finished OpenXR VR.

## NEWLY RECOVERED FULL-VR RESULT CLASSIFICATION

### V42 — working integration, depth-reprojection architecture
Artifact: `BF3VR_FULL_VR_V42_RESULT_20260817_004216.zip`.

Recorded verdict: `FULL_VR_LIVE_STABLE_RIGHT_HAND`.

YES included OpenXR session, target swapchain, center camera, selected scene depth, center-frame publication, visible VR, same-tick depth stereo, temporal coherence, projection closure, Right Touch actions/pose, stable engine aim and stable weapon-offset readback.

But the same status explicitly states:
`ONE BF3 CENTER SIMULATION TICK -> CORRECTED UNION COLOR+DEPTH -> GUARDED TWO-EYE OPENXR REPROJECTION`
and `NATIVE_DUAL_GEOMETRY_REENTRY=NOT_USED`.

**STATE:** V42 proves center-frame+depth OpenXR transport/integration and Right Touch/aim plumbing. It does not prove true second-eye geometry.

### V43 — infrastructure regression, not renderer falsification
Artifact: `BF3VR_FULL_VR_V43_RESULT_20260817_010003.zip`.

Recorded verdict: `PARTIAL`.

OpenXR, target swapchain, controller pose/actions, head-camera path, engine aim and viewmodel telemetry were alive, but center camera/depth/visible VR/stereo/projection closure were NO.

Native root cause:
`MH_EnableHook Draw idx=13 ... failed=9`
then
`FATAL D3D11 observer hook installation failed`.

**STATE:** V43 is an observer-core infrastructure failure. Do not treat it as scientific evidence against V42/V431 architecture.

### V431 — full plumbing recovered, final depth-warp architecture falsified visually
Artifact: `BF3VR_FULL_VR_V431_RESULT_20260817_011423.zip`.

Recorded analyzer verdict: `FULL_VR_PROVEN_HEAD_RIGHT_VIEWMODEL_LIVE`.

YES included OpenXR, target swapchain, center camera/depth, center-frame publication, visible VR, same-tick depth stereo, temporal coherence, projection closure, Right Touch pose/actions, head camera, stable engine aim and viewmodel telemetry.

However it still used one center color+depth frame and explicitly did not use native dual-geometry reentry.

The preserved `V431_FAILURE_POSTMORTEM.txt` is decisive for final visual quality:
- XR eye captures showed foreground/disocclusion tearing;
- one center color+depth image cannot reconstruct hidden second-eye geometry;
- the depth-warp renderer was retired for v5;
- v4.3.1 weapon offset write/readback did not prove physical Right Touch weapon placement.

**STATE:**
- observer-core repair and center/depth/OpenXR/controller/head plumbing: PROVEN;
- single-center-frame depth reprojection as normal final VR: FALSIFIED;
- v4.3.1 offset write/readback as physical Touch-space weapon ownership: FALSIFIED.

### V50 — actual result exists, scientific verdict still UNKNOWN
Inventory confirms `BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip` and a result tree containing native/XR logs, `FULLVR_STATUS.txt`, VU logs, source snapshot and `XR_EYE_CAPTURES`.

The accessible Library evidence currently exposes the tree/inventory, not the V50 RESULT payload contents.

**STATE:** UNKNOWN / COLD RECOVERY REQUIRED. Do not infer success from `REAL_GEOMETRY_STEREO_RIGHT_HAND` in the package name.

## POST-TWO-KEY NATIVE-EYE LINE — EXISTING, NOT YET FULLY CLASSIFIED
Known existing result lineage:
- `BF3VR_NATIVE_EYE_BOUNDARY_RESULT_20260818_031311`
- `BF3VR_HARDPATCH_SCHEDULER_LOCATOR_v0.1.0`
- `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_034635.zip`
- `BF3VR_NATIVE_EYE_OUTPUT_CAPTURE_RESULT_20260818_040514.zip`
- `BF3VR_NATIVE_EYE_PAIR_CAPTURE_v0.3.1_PATCH_WINDOWS_SAFE`
- later `BF3VR_RENDER_OWNER_ABI_RESULT_20260818_133837.zip`

The output-capture tree is confirmed to contain `EYE_OUTPUT_NATIVE.log`, `SUMMARY_FIRST.txt`, scheduler source, VEXT logs and build/injection evidence.

Therefore another native-eye boundary/output/pair/ABI probe is **STOP PATH** until these exact results are read.

## LATE v1.24 LINE — STILL REQUIRES COLD VERDICT RECOVERY
Existing actual result families:
- `BF3VR_NATIVE_MVP_RESULT_V124_TRUE_STEREO_SHADOW_SAFE_run_v124_true_stereo_20260817_164231.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_INVVP_CLOSURE_20260817_172925.zip`
- `BF3VR_NATIVE_MVP_RESULT_V124_CAUSAL_FORCE_20260817_183956.zip`

Do not classify final stereo quality from package names or counters alone.

## PROVEN FOUNDATION — DO NOT REDISCOVER
- BF3/VU x86 D3D11 -> x64/OpenXR display transport works.
- Real BF3 frames have reached Quest/OpenXR historically.
- `CameraEntityData` / `TakeControl` controls the actual BF3 camera.
- body-follow + HMD yaw/pitch/roll/XYZ works.
- head bone 45 hide works.
- true two-eye OpenXR projection infrastructure exists.
- main 0x160 / 352-byte camera packet and dependent matrix families were mapped.
- downstream PS/VS/CS inverse-VP/deferred families were identified.
- Two-Key native same-Present dual-eye scheduler is causally observed.
- AER frame N/N+1 is not coherent production stereo.
- `+0x2A3020` is not a full RenderView reentry.

## CURRENT ARCHITECTURE RANKING
1. **Two-Key native same-Present scheduler + existing post-Two-Key native-eye/output/ABI lineage** — primary.
2. **V50 real-geometry integration branch** — potentially valuable, but actual RESULT verdict still UNKNOWN.
3. **V42/V431 center-color+depth reprojection** — proven transport/integration fallback only; visually falsified as normal final VR.
4. **Adjacent-frame AER** — diagnostic/capability proof only.

## PRESERVED FALLBACK
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d`.

## CURRENT GATE
**COLD RECOVER AND CLASSIFY V50 + POST-TWO-KEY NATIVE-EYE/OUTPUT/ABI + LATE v1.24 BEFORE ANY NEW LIVE.**

Required remaining questions:
1. What did V50 actually render and submit, and what did its XR eye captures show?
2. Did the post-Two-Key native-eye sequence identify exact image-bearing LEFT/RIGHT resources and stable pair ownership?
3. What did the late v1.24 true-stereo/INVVP/causal-force captures actually prove or falsify?
4. Which user-visible headset observations map to those exact runs?

Only after these are cold-closed: recompute one missing primary fact and decide whether LIVE is justified.

## STOP RULE
Do not build another native-eye observer, output/pair capture, render-owner ABI probe, depth compositor, AER variant or broad recon package while the exact existing results above remain unread.
