# BF3VR — PROVEN

## VeniceEXT / camera control
- The BF3VR camera probe loaded through Venice Unleashed client mod delivery.
- VeniceEXT exposes CameraEntityData creation/control paths and allows per-frame camera transform manipulation.
- Camera experiments exercised translation, yaw/pitch/roll and FOV stages, establishing a viable engine-camera control surface.

## Stereo / runtime observations
- Two-eye output has been reached experimentally, but duplicated-eye output by itself is not proof of correct stereo.
- A tested NVAPI stereo oracle observed BF3 querying stereo-enable state at startup; toggling runtime enable state after startup did not change the tested render schedule.
- A boot-time forced-enabled experiment therefore became the relevant branch for checking startup-path dependence.

## Source / beta archaeology
- A July 2011 BF3 beta/server PDB corpus is available as a lineage source.
- Reflection harvesting produced thousands of FieldInfo candidates and a validated class/field corpus usable for retail mapping.

## Aim path
- VeniceEXT exposes external aim-direction integration surfaces that can be driven independently from the camera path; this remains secondary to rendering correctness.
