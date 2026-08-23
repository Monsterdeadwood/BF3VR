# BF3VR — GATES

## G0 — Evidence consolidation
**PASS:** beta/PDB, VeniceEXT, NVAPI and runtime observations are separated into proven facts, falsified paths and candidates.

## G1 — Same-frame coherent stereo
**PASS:** both eyes render from one latched simulation/HMD pose with distinct per-eye offsets/projection; no flat duplication, eye swap or weapon divergence caused by temporal scheduling.

## G2 — Single authoritative camera pose
**PASS:** engine camera applies body/HMD rotation exactly once; eye-only stereo adds only eye separation/projection, not a second head rotation.

## G3 — Stable render-path integration
**PASS:** the stereo path survives map/load transitions and preserves shadows/post effects expected from the chosen baseline.

## G4 — Controller aim / weapon separation
**PASS:** weapon aim can follow controller-derived aim independently of HMD camera while preserving stereo coherence.

## Current gate
**G1**, while G2 evidence is gathered in parallel because the two are tightly coupled but must not be mutated simultaneously.
