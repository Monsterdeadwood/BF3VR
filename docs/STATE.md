# BF3VR State

## Current gate
Produce stable, coherent stereo and correct camera behavior in Battlefield 3 / Venice Unleashed before deeper weapon/hand integration.

## Current known state
- Venice Unleashed client build used in research: build 20939, VeniceEXT engine 1.16.0.
- CameraEntity-based control is available through VeniceEXT and can take control of the camera transform.
- Experimental runs reached duplicated/two-eye output, but several variants still behaved as a flat image shown to both eyes or produced divergent weapon images.
- Pair-pose latch and eye-only stereo variants were tested; the user-reported F-key variants did not produce a correct final match.
- NVAPI stereo boot-path research showed that BF3 queries stereo enable state at startup; toggling after startup did not change the observed schedule in the tested oracle.
- July 2011 beta/PDB archaeology produced a large reflection/FieldInfo corpus useful for retail candidate generation.

## Operating protocol
- SOURCE-FIRST / PDB-FIRST before new expensive runtime probes where lineage material exists.
- PARALLELIZE EVIDENCE, SERIALIZE MUTATION.
- One intrusive causal mutation at a time with a written prediction.
- Do not resume weapon/hand work if it distracts from the stereo/camera gate.

## Next
1. Consolidate the exact stereo scheduling/render-target evidence already gathered.
2. Separate engine-camera control from eye-only stereo injection.
3. Identify the smallest remaining fact that blocks a coherent same-frame stereo pair.
