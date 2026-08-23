# BF3VR — FROZEN BASELINE

## Status
**FROZEN / STOPPED.** This file is a resume contract, not authorization for new LIVE work.

## Preserved runtime facts
- Venice Unleashed client research baseline: build 20939
- VeniceEXT: 1.16.0
- CameraEntity / LinearTransform control path exists and was exercised
- OpenXR x64 sidecar/display-chain work exists, including explicit visible red/blue projection bootstrap before BF3 takeover
- multiple native stereo/reentry/pairlock variants exist in the historical corpus
- NVAPI stereo enable state was observed at startup; post-start toggles did not change the tested render schedule

## Preserved static corpus
Beta/PDB archaeology retained approximately:
- 12,851 FieldInfo candidates
- 1,313 validated classes
- 7,262 fields

## Not a working GOLDEN
No current BF3 build is promoted here as a protected playable stereo GOLDEN. Historical native MVP versions are evidence/donors, not an active baseline.

## Resume mutation rule
If the project is explicitly resumed:
1. read `docs/SYNC.md` and `research/RESULT_INDEX.md`;
2. choose one exact retail camera/per-view constant-buffer or render-schedule owner;
3. verify passively;
4. one predicted intrusive mutation only;
5. do not repeat old F-key tuning or NVAPI-after-start experiments.

## Freeze invariant
No new experiment should be generated merely because a historical package exists. The next experiment must reduce distance to one concrete retail ownership gate.
