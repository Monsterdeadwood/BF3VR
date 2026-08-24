# BF3VR — RESULT INDEX

Project status: **ACTIVE — COLD/PASSIVE RESUME**. Updated 2026-08-24 with preserved evidence through 2026-08-18.

## LATEST STRONGEST RESULT — 2026-08-18
### `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip`
**Class:** STRONG CAUSAL NATIVE SAME-PRESENT DUAL-EYE CANDIDATE.

Three phases isolated the two gates:
- A: engine stereo OFF, NV activation not forced.
- B: engine stereo ON, NV activation not forced.
- C: engine stereo ON, NV activation forced ON.

B stayed effectively mono: no L/R eye switches and ~1x control render work.

C produced:
- L/R eye states `4079/4079`;
- opposite-eye same-Present transitions `7750`;
- ~2x draws/present;
- ~2x depth clears/present;
- ~1.99x full-size RT binds/present.

Verdict: `TWO_KEY_NATIVE_SAMEFRAME_DUAL_EYE_STRONG_CANDIDATE`.

Next: exact `EYE_BOUNDARY` caller chain + L/R RT/resource identity, then bind those exact native outputs to the existing OpenXR transport.

## 2026-08-18 / 2026-08-17 — preserved Bloodhound result family
The preserved corpus records these result archives as evidence to mine before any new LIVE:
- `BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260818_033428.zip`
- `BF3VR_BLOODHOUND_FULL_AUTOPSY_TURBO_RESULT_20260817_195110.zip`
- `...171519.zip`
- `...162841.zip`
- `...154628.zip`
- `...055341.zip`

Also preserved:
- `BF3VR_BLOODHOUND_NATIVE_STEREO_GATE_RESULT_20260816_170357.zip`
- V02/V03/V04/V051/V052/V061 native-stereo gate result families
- `BF3VR_BLOODHOUND_RENDERVIEW_DEPTH_ORACLE_V102_RESULT_20260816_203648.zip`
- `BF3VR_BLOODHOUND_RENDERVIEW_DEPTH_ORACLE_V110_RESULT_20260816_205303.zip`
- `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_010418`

These names are evidence of preserved local result artifacts, not automatic scientific verdicts. Import conclusions only after reading their contents.

## 2026-08-17 — FULL AUTOPSY v1.1.5 HARD RESUME
**Static run:** `RUN_FULL_AUTOPSY_V11_TURBO_20260817_053402`
**Class:** STATIC CORPUS REUSE SUCCESS / RUNTIME INJECTOR FAILURE.

The resume located exact beta/PDB/IDB assets, reused an existing x86 build, loaded the VeniceEXT module, initialized the server and found graphical VU client PID 24808. Injection failed repeatedly in `Inject-Early.ps1` with `IndexOutOfRangeException`; original state was restored. No renderer hypothesis should be marked FAIL from this run.

## Reverse-SDK RenderView layout evidence
`BF3VR_HOTSET_REPAIR_v1.2.bat` reconstructs a JetSpeedBF3-derived relative layout including:
- `RenderViewDesc +0x64 stereoSeparation`, `+0x68 stereoConvergence`;
- RenderView matrices `+0x200..+0x440`;
- candidate size `0x480`;
- GameRenderViewParams current/previous views at `+0x000/+0x480`.

Class: **SOURCE/LINEAGE CANDIDATE**, not retail runtime proof.

## Primary deep archive — 2026-08-16
`BF3VR_MASTER_HANDOFF_FULL_20260816.md`
SHA256 `8F70FD7389BFB86169308AC2ADBCFA769218D47714497F83845DB1D9BCF90D85`
20,979,007 bytes / 335,611 lines.

The master handoff remains authority for pre-Aug-17 history but is superseded for CURRENT GATE by later runtime results.

## 2026-08-13 — VeniceEXT Camera Probe EXP01
**Artifact:** `BF3VR_VU_EXP01_KEYED_RESULT_20260813_035946.zip`
**Class:** PROVEN CAMERA-CONTROL BASELINE.

## v1.8 / v1.9 — GPU/OpenXR bridge
**Class:** PROVEN INFRASTRUCTURE.

World-locked OpenXR display plus x86 D3D11 -> x64 GPU transport with keyed/shared resources.

## v1.10 — CAMERA / PROJECTION DISCOVERY
**Class:** PASSIVE DISCOVERY.

Led to the 0x160 camera packet model.

## v1.12.2 / v1.12.3 — CameraEntity HMD center / body follow
**Class:** PROVEN CAMERA/BODY 6DoF.

## v1.12.4 — self-body
**Class:** PROVEN NARROW RESULT.

Head bone 45 can be hidden.

## v1.12.5 — FirstPersonTransform oracle
**Class:** NEGATIVE as visible weapon owner.

## v1.15 family — true two-eye OpenXR
**Class:** PROVEN TRANSPORT/PROJECTION CAPABILITY.

## AER / alternating-eye renderer
**Class:** CAPABILITY PROOF + FINAL-PATH FALSIFICATION.

Distinct eye geometry exists, but adjacent game-frame pairing is temporally incoherent.

## v1.20 / v1.23 / v1.24 coherence family
**Class:** IMPORTANT SCHEDULING EVIDENCE / NOT FINAL.

## v1.22 downstream coherent-eye family
**Class:** STRONG CAUSAL DEFERRED-CAMERA EVIDENCE.

Main + CS + PS + VS eye state reached; shadows improved.

## `+0x2A3020` reentry
**Class:** FALSIFIED as full RenderView/world reentry.

## Controller external-aim family
**Class:** PARTIAL / DOWNSTREAM.

## Beta/PDB archaeology
**Class:** STATIC CANDIDATE GENERATOR.

~12,851 FieldInfo candidates, ~1,313 validated classes, ~7,262 fields.

## v2.2 -> v2.3.4 depth transport
**Class:** PRESERVED FALLBACK.

Exact package:
`BF3VR_OPENXR_SINGLE_FRAME_TETHER_DEPTH_v2.3.4_SERVER_NONBLOCK_FIX.zip`
SHA256 `3a5e64c541b6369319c96774b940eea11fa4fa41ece2590ae0d8ea422f4e9e7d`.

The depth route was the 2026-08-16 current gate, but the later native Two-Key result supersedes it as primary architecture.
