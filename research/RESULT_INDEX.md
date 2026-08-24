# BF3VR — RESULT INDEX

Project status: **FROZEN / STOPPED**. Updated 2026-08-24 from the normalized 2026-08-16 master handoff.

## Authority
Primary deep archive:
`BF3VR_MASTER_HANDOFF_FULL_20260816.md`
SHA256 `8F70FD7389BFB86169308AC2ADBCFA769218D47714497F83845DB1D9BCF90D85`
20,979,007 bytes / 335,611 lines.

This repository stores normalized state, not the entire 20 MB appendix payload.

## 2026-08-13 — VeniceEXT Camera Probe EXP01
**Artifact:** `BF3VR_VU_EXP01_KEYED_RESULT_20260813_035946.zip`
**Class:** PROVEN CAMERA-CONTROL BASELINE.

CameraEntity control was exercised across world/local translation, yaw/pitch/roll and FOV stages. Establishes a real engine-camera control surface; does not prove final stereo scheduling.

## v1.8 / v1.9 — GPU/OpenXR bridge
**Class:** PROVEN INFRASTRUCTURE.

World-locked OpenXR display plus x86 D3D11 -> x64 GPU transport. Historical v1.9.1 is an important parent with named shared texture and keyed-mutex synchronization.

## v1.10 — CAMERA / PROJECTION DISCOVERY
**Class:** PASSIVE DISCOVERY.

Read-only D3D11 hooks/census identified camera/projection packet candidates and led to the 0x160 camera packet model.

## v1.12.2 / v1.12.3 — CameraEntity HMD center / body follow
**Class:** PROVEN CAMERA/BODY 6DoF.

Camera follows soldier; HMD rotation/translation reaches actual BF3 camera. Do not rediscover CameraEntity ownership.

## v1.12.4 — self-body
**Class:** PROVEN NARROW RESULT.

Head bone 45 can be hidden.

## v1.12.5 — FirstPersonTransform oracle
**Class:** NEGATIVE.

Large synthetic transform changes did not move visible weapon/viewmodel as predicted. Not the proven final weapon owner.

## v1.15 family — true two-eye OpenXR
**Class:** PROVEN CAPABILITY.

Two-eye `XrCompositionLayerProjection` exists and distinct eye geometry reaches OpenXR.

## AER / alternating-eye renderer
**Class:** CAPABILITY PROOF + FINAL-PATH FALSIFICATION.

Depth/parallax can be visible, but L/R were rendered from different game/HMD moments. Example preserved mismatch: LEFT poseSeq 3998 vs RIGHT poseSeq 4246. Final AER architecture closed.

## 2026-08-14/15 — v1.20 stereo coherence family
**Artifact:** `BF3VR_NATIVE_MVP_RESULT_v1_20_STEREO_COHERENCE_20260814_235058.zip`
**Class:** INCOMPLETE / NOT FINAL.

Historical logs include repeated `COHERENCE_END ... state=INCOHERENT` markers. Later pair-pose work superseded broad tuning.

## v1.23 / v1.24 — PAIR-POSE LATCH
**Class:** IMPORTANT SCHEDULING EVIDENCE / NOT FINAL.

v1.23 exposed pose mismatch across adjacent eyes. v1.24 latched one tracking sample across LEFT+RIGHT and rejected mixed-pose pairs. Did not become accepted final renderer.

## v1.22 — downstream coherent-eye family
**Class:** STRONG CAUSAL EVIDENCE.

`ordinal 6 / NEAREST_PRE_CS` reached main + CS + PS + VS eye state and `FIRST_FULL_COHERENT_EYE_READY`; shadows improved. Supports downstream inverse-VP/deferred state as a real stereo artifact contributor.

## `+0x2A3020` reentry experiment
**Class:** FALSIFIED.

Stretched/incomplete subpass-like output; not full RenderView/world reentry.

## Right controller aim proof v1.0.1
**Class:** PARTIAL / DOWNSTREAM.

Quest RIGHT pose -> OpenXR x64 helper -> UDP 32182 -> VeniceEXT external aim path (`AimDir` / `UseExternalAimDir`). No final ballistics or visible weapon ownership proof.

## NVAPI STEREO BOOT GATE ORACLE v1.0 / v1.1.0
**Class:** PROVEN BOOT-PATH OBSERVATION / CLOSED AS SUFFICIENT SOLUTION.

BF3 queried stereo enable at startup; post-start toggles did not alter the tested schedule. Does not falsify Frostbite native stereo architecture because Frostbite-side `StereoEnable` remained separate.

## Beta/PDB reflection archaeology
**Tools:** `BF3VR_PDB_ORACLE v0.1.0`, `JUL13 XREF ORACLE v1.1.0`, `REFLECTION ORACLE v2.0.0 -> v2.0.1`.
**Class:** STATIC / CANDIDATE GENERATOR.

Preserved scale:
- ~12,851 FieldInfo candidates
- ~1,313 validated classes
- ~7,262 fields

Dedicated-server renderer bodies are often stubs; use names/signatures, not byte transfer.

## Porous ingest
**Artifact:** `_POROUS_OUT/BF3VR_POROUS_RESULT_20260814_201811.zip`
**Class:** SUPPORTING CORPUS.

## Total Recon / Bloodhound / Observatory
**Class:** FROZEN INFRASTRUCTURE / ARCHIVE.

Useful corpus and narrow passive tooling, but not the primary current path.

Historical static run reference:
`RESULTS/RUN_FULL_AUTOPSY_V11_TURBO_20260817_053402`.

## v2.2.0 OBSERVATORY_DEEP
**Class:** PROVEN PARENT / DEPTH BLOCKER DISCOVERY.

Observed direct shared depth failure:
`DEPTH_SHARED_CREATE_FAILED 2560x1440 srcFmt=44 shareFmt=44 hr=0x80070057`.
Format 44 = `R24G8_TYPELESS`.

## v2.3.0 DEPTH_TRANSPORT
**Class:** NOT TESTED.

x86 build failed (`snprintf_s`, missing `V2ReleaseDepthSource`).

## v2.3.1 BUILD/RUNNER FIX
**Class:** NOT TESTED.

Native compile fixed; preflight broke because delayed expansion corrupted PowerShell regex syntax.

## v2.3.2 PREFLIGHT FIX
**Class:** BUILD PROGRESS / RUNTIME NOT TESTED.

Preflight PASS, x86 PASS, XR64 project compile failed on two source-level issues.

## v2.3.3 XR64 BUILD FIX
**Class:** INFRASTRUCTURE PASS / DEPTH HYPOTHESIS NOT TESTED.

Proved preflight, x86 build, XR64 build and XR session creation. Runner then blocked graphical client launch on a fresh server-log/Zeus gate. Server log remained 0 bytes.

## v2.3.4 SERVER NONBLOCK FIX
**Class:** PREPARED / UNRUN in the master handoff.

Renderer/depth/XR code unchanged from v2.3.3. Runner changed only to launch client after a 7-second server warmup regardless of log/Zeus state.

**Exact resume target:** recover/verify package identity, run unchanged, collect `BF3VR_V234_DEPTH_TRANSPORT_RESULT_*.zip`, inspect depth gates D3-D7 first.
