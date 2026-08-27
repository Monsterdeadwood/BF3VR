# BF3VR — EVIDENCE HANDOFF — 2026-08-27

Purpose: compact restart contract after reconciling GitHub with preserved Aug-17/18 RESULT artifacts.

## PROVEN
1. **Native same-Present scheduler condition.** `BF3VR_TWO_KEY_NATIVE_STEREO_RESULT_20260818_022103.zip` causally proves the tested BF3/VU renderer enters L/R native eye states inside one Present when BOTH Frostbite `stereoEnable=true` and NvAPI `IsActivated=true` are present. Full-gate counts: L=4079, R=4079, opposite same-Present transitions=7750, render-work metrics ~2x control.
2. **Camera ownership.** CameraEntity/TakeControl controls the actual engine camera; HMD 6DoF/body-follow and head bone45 hide were proven historically.
3. **OpenXR transport.** x86 BF3 D3D11 -> x64 OpenXR transport and true two-eye projection infrastructure work.
4. **Camera/deferred state map.** Main 0x160/352-byte camera packet plus downstream PS/VS/CS inverse-VP/deferred families are mapped as historical runtime evidence.
5. **V42 integration.** Center camera+depth -> same-tick two-eye OpenXR reprojection, Right Touch actions/pose and engine aim can run together.
6. **V431 integration.** Observer-core repair restored center camera/depth/OpenXR/controller/head/viewmodel plumbing with all major status fields live.
7. **V43 diagnosis.** Its PARTIAL result was caused by D3D11 observer Draw-hook enable failure, not a renderer architecture negative.

## FALSIFIED / CLOSED
1. Adjacent-frame AER as final stereo.
2. `+0x2A3020` as full RenderView/world reentry.
3. Main-View-only matrix surgery as coherent final eye state.
4. Dedicated-server PDB renderer byte transfer to retail.
5. `Client:UpdateFirstPersonTransform` as visible weapon owner.
6. One-center-frame color+depth reprojection as final normal VR. V431 eye captures/postmortem show foreground/disocclusion tearing because hidden second-eye geometry cannot be reconstructed.
7. V431 weapon-offset write/readback as proof of physical Right Touch weapon placement.
8. Rebuilding native-eye/output/pair/ABI observers before reading the existing post-Two-Key results.

## STILL UNKNOWN — HIGHEST VALUE
1. **V50 actual verdict.** `BF3VR_FULL_VR_V50_RESULT_20260817_014548.zip` exists and inventory shows `FULLVR_STATUS.txt`, native/XR logs and eye captures, but accessible evidence currently exposes only the tree, not payload contents.
2. **Post-Two-Key eye ownership.** Exact conclusions inside native eye boundary, native output capture, pair capture and render-owner ABI result families remain to be recovered.
3. **Late v1.24 verdicts.** True-stereo/shadow-safe, INVVP closure and causal-force result/capture interpretation remains pending.
4. **Exact user-visible mapping.** Some historical headset observations must still be tied to exact late-result timestamps.
5. **Physical visible weapon ownership/ballistics.** Controller pose/aim plumbing works, but final Touch-space visible weapon transform and projectile-direction ownership are not proven.

## CURRENT ARCHITECTURE RANKING
1. Two-Key native same-Present scheduler + existing post-Two-Key native-eye/output/ABI continuation.
2. V50 real-geometry integration branch — UNKNOWN until result payload is read.
3. V42/V431 center-depth reprojection — fallback/integration donor only.
4. AER adjacent-frame — diagnostic only.

## LAST GOOD BASELINES THAT MUST HOLD
- Two-Key causal scheduler proof.
- CameraEntity HMD/body control.
- x86->x64 OpenXR transport.
- true two-eye OpenXR projection infrastructure.
- V42/V431 proven integration plumbing.

## CURRENT GATE
**COLD ONLY:** recover V50 payload + post-Two-Key native-eye/output/ABI result contents + late v1.24 verdicts/captures.

No new LIVE is justified while these exact existing artifacts remain unread.

## STOP RULE
Do not create another BAT/DLL/oracle/probe/capture for eye boundary, pair output, ABI, AER or depth reprojection unless COLD recovery identifies a specific missing fact not answered by the existing result lineage.

## FUTURE LIVE PREFLIGHT CONTRACT
Before any future LIVE/build/injection/capture, write exactly:

MISSING FACT: one exact unresolved fact after COLD saturation.  
WHY NOT COLD: concrete reason static/preserved evidence cannot answer it.  
PASS: one causal observable that would prove the fact.  
FAIL: one causal observable that would falsify the hypothesis or invalidate the run.  
BASELINE MUST HOLD: Two-Key + CameraEntity/OpenXR + accepted recovered integration baselines remain healthy.

If these five lines cannot be filled honestly, do not create the experiment.
