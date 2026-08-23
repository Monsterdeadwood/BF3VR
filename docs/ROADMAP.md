# BF3VR — ROADMAP

1. Consolidate VeniceEXT, NVAPI, beta/PDB and native stereo evidence into one synchronized state.
2. Close same-frame stereo: one latched pose, distinct eye offsets/projection, no temporal eye swap.
3. Make CameraEntity the single authoritative body/HMD camera transform and keep native stereo eye-only.
4. Verify persistence across load/map transitions and preserve rendering features required by the baseline.
5. Re-enable controller aim only after stereo/camera gates pass.
6. Add regression matrix, one-click install/restore and compact tester diagnostics.

The project advances by gates, not by accumulating experimental versions.
