# BF3VR — NEXT

Updated: **2026-08-31 — R1 Two-Key consumed camera-CB lineage.**

Canonical state: `docs/SYNC.md`.
Current claim: `BF3-R1-TWOKEY-EYE-CAMERA-BRIDGE`.

## STATUS

**ACTIVE — COLD. NO LIVE AUTHORIZED YET.**

## DO NOT REOPEN

Already sufficiently closed for current R1:
- same-Present native LEFT/RIGHT scheduler;
- explicit repeated `NvAPI_Stereo_SetActiveEye` RIGHT/LEFT control path;
- stable LEFT -> RIGHT major epochs;
- complete image-bearing FP16 HDR world checkpoint for both eyes;
- native per-eye legacy raster/projection divergence;
- normal/G-buffer world disparity remaining approximately one ~40.5 px translation across substantially different depths;
- Two-Key + legacy S/C as full Quest-correct physical 1/Z geometry = **FALSIFIED**;
- setupViews-like per-eye WorldViewDesc/RenderView construction and legacy S/C projection path;
- `0x006C3A90` strong target structural `RenderView::updateMatrices` anchor;
- existing source implementation of physical `+/-IPD/2` camera translation and its dependent matrix closure.

Do not create another generic output probe, RTV selector, scheduler census, matrix-family census, AER variant or broad native-transform hunt.

## SINGLE CURRENT QUESTION

**Which concrete 0x160 camera-CB generation is actually consumed by LEFT vs RIGHT native Two-Key draws, and at which known camera/geometry layer does reproducible L/R divergence first appear?**

The required causal chain is now:

```text
SetActiveEye / eyeEpoch
        ↓
0x160 Map / Unmap @ +0x2A2240
        ↓
CAMERA_CB_GENERATION #G
{ View, Projection, VP, PVrot, cameraPos, hash }
        ↓
VSSetConstantBuffers(slot=2)
        ↓
CURRENT VS SLOT2 = generation #G
        ↓
Draw / DrawIndexed / DrawInstanced
{ DeviceContext*, ThreadId, Present, eyeEpoch, generation #G }
```

The bridge closes only when the concrete generation **actually consumed by eye-owned draws** is identified. A nearby camera write is not sufficient.

## WHY SIMPLE SETACTIVEEYE -> 0x160 ORDERING IS NOT ENOUGH

Preserved v1.22 statistics:

```text
patchedFrames = 14810
patchedWrites = 179349
~12.1 structurally valid 0x160 writes / frame
```

Therefore:

```text
0x160 write != one eye
nearest write after SetActiveEye != causal eye camera packet
```

A PASS based only on chronological proximity would be vulnerable to prep/streaming/secondary camera traffic.

## REUSE-ONLY CORRELATOR DESIGN

No new D3D framework is needed.

Existing v1.22 CB observer already has:

```text
MapHook
UnmapHook
VSSetConstantBuffersHook
ObserverContextState::vsSlots[]
0x160 structural classifier
caller vu.exe+0x2A2240
```

Existing v0.3.7 / v0.3.7.1 native-eye lineage already has:

```text
SetActiveEye
Present / native eye epoch
Draw
DrawIndexed
DrawInstanced
RT topology
```

Correct implementation rule:

```text
v0.3.7 native scheduler lineage
        +
read-only subset of v1.22 CB observer
```

No `V15ApplyEyePatch`, no projection change, no OpenXR injection, no staging/BMP capture.

Preserved baseline also reported `ExecuteCommandList = 0` across the relevant high-draw phases. This is not a universal Frostbite guarantee, so every correlation row must still carry:

```text
DeviceContext*
ThreadId
Present
CB generation
eyeEpoch
```

## DIVERGENCE LADDER

Primary harvest:

```text
                    LEFT      RIGHT
0x160 packet          ?          ?
VS slot2 used         ?          ?
PS/VS InvVP +0x130    ?          ?
CS InvVP +0           ?          ?
normal G-buffer     DIFFER     DIFFER   [already closed]
```

Find the **first reproducible DIFFER**.

Interpretation:

### A — 0x160 already differs

```text
native eye -> 0x160 -> geometry
```

Then the known camera packet is the early optics actuator candidate and the old physical-IPD bundle becomes reusable after causal closure.

### B — 0x160 same, later VS/InvVP differs

Stereo divergence is introduced after the known camera packet. Do not patch 0x160 as production owner; localize the later RenderView/shader-state seam.

### C — all known camera/InvVP families same, normal G-buffer differs

A separate stereo-specific vertex constant/state is likely responsible. Stop camera surgery and chase only that state.

## COLD WORK NOW

Try, in order:
1. recover the exact `v0.3.7` `scheduler_oracle.cpp` parent source. `v0.3.7.1` changed wrapper identity checking only; scheduler source remained byte-identical;
2. recover the smallest exact v1.22 source subset implementing Map/Unmap, `ObserverContextState::vsSlots[]`, VS slot binding and the 0x160 classifier;
3. construct the correlator only by REUSE -> ADAPT of those two source lineages;
4. run static/build selftests that assert mutation APIs and old `V15ApplyEyePatch` are absent;
5. only after exact-source identity and no-mutation checks pass may a passive same-run correlation ticket be considered.

Current GitHub does not contain the historical runtime source bodies; it contains canonical state/control-plane plus COLD recovery tooling. Do not reconstruct a large scheduler from prose when exact ancestor bytes can be recovered.

## PASSIVE CORRELATION TICKET — DEFINED, NOT YET AUTHORIZED

MISSING FACT: which concrete 0x160/VS-slot2 camera-CB generation is actually consumed by LEFT vs RIGHT native Two-Key draw epochs, and where the first reproducible L/R matrix divergence appears.
WHY NOT COLD: preserved runs separately prove native SetActiveEye epochs and the 0x160 camera packet, but no same-run evidence binds a specific camera-CB generation to eye-owned draws; old AER matrices are not native Two-Key proof.
PASS: same-Present LEFT/RIGHT draws map deterministically to concrete CB generations and reveal the first L/R divergence layer with magnitude/sign consistent with measured native stereo geometry.
FAIL: CB generations cannot be causally attached to eye-owned draws, or all observed known camera/InvVP layers remain identical despite valid L/R geometry output.
BASELINE MUST HOLD: v0.3.7 Two-Key native scheduling and current L/R geometry remain unchanged; no stereo settings, camera matrices, OpenXR state, GPU resources, staging resources, BMP capture or renderer state are mutated.

## OWNERSHIP INVARIANT

```text
CENTER_POSE latch once per Present / XrView pair
EYE_ID      changes per native eye epoch
HMD_CENTER  exactly once
PHYSICAL_IPD per eye

POSE_LATCH != EYE_LATCH
```

## FIRST CAUSAL GEOMETRY MUTATION — AFTER CORRELATOR PASS ONLY

Only after the consumed-CB bridge is proven may the first geometry mutation change **one physical variable only**:

```text
+/- IPD/2 VIEW ORIGIN
```

Use the proven native eye-owned camera generation. Preserve:
- native scheduler;
- legacy native projection for this first test;
- CameraEntity HMD center;
- weapon/aim;
- OpenXR transport;
- full-resolution/shadow-safe gate.

Dependent writes are mathematical closure of the one camera-origin mutation, not extra hypotheses:

```text
View
cameraPos
ViewProjection
sky ViewProjection
inverse ViewProjection when consumed
```

PASS signature:

```text
near-world disparity materially > far-world disparity
```

and the observed model should gain a physical term approximately:

```text
d(Z) = C_legacy + f * B / Z
```

FAIL:
- disparity remains effectively rigid;
- the proven consumed camera generations do not observe opposite native eye states;
- eye sign/epoch ownership is inconsistent;
- Two-Key/HDR baseline regresses.

Only after causal physical geometry is proven should legacy S/C optical offset be neutralized/replaced and exact OpenXR asymmetric FOV become the production projection owner.