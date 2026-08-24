# BF3VR — ENVIRONMENT / PATHS

Updated: 2026-08-24 from normalized handoff and historical project records. Paths are historical observed locations; verify existence/hash before a resumed LIVE.

## Target
- Game: Battlefield 3 / Frostbite 2
- Runtime/mod host: Venice Unleashed
- Historical VU build: 20939
- VeniceEXT: 1.16.0
- Render API: D3D11
- HMD: Meta Quest 3 / Quest Link
- OS: Windows 10 x64
- GPU used in research: NVIDIA RTX 4070 Laptop

## Historical local paths
BF3:
- `D:\Games\BF\BF3`
- `D:\Games\BF\BF3\bf3.exe`

VU:
- `%LOCALAPPDATA%\VeniceUnleashed\client\vu.exe`
- historical explicit path: `C:\Users\User\AppData\Local\VeniceUnleashed\client\vu.exe`

Main BF3VR workspace:
- `C:\GOG Games\Far Cry 2\BF3VR_NATIVE_MVP_v1`
- later lab reference: `C:\GOG Games\Far Cry 2\BF3VR_BLOODHOUND_LAB_v1.0`

The parent folder name `Far Cry 2` is historical workspace organization only. It does **not** identify the BF3 target or engine.

VU dedicated server:
- `%USERPROFILE%\Documents\Battlefield 3\BF3VR_Server`
- Admin: `%USERPROFILE%\Documents\Battlefield 3\BF3VR_Server\Admin`
- Camera probe mod historically appeared under `...\Server\Admin\Mods\bf3vr-camera-probe` and later `...\BF3VR_Server\Admin\Mods\bf3vr-camera-probe`.

## Typical historical lab test
- serverName: `1`
- password: empty
- map: `MP_Subway` / Operation Metro
- mode: `ConquestLarge0` / Conquest 64
- localhost dedicated-server workflow

## Controller transport
Historical right-controller branch:
- Quest RIGHT OpenXR pose
- x64 helper
- UDP port `32182`
- VeniceEXT external aim path

This is not the active renderer transport and is not a final ballistics proof.

## Shared research tool root
Canonical shared VR research tool root used across projects:
`C:\GOG Games\VR Research Tools`

Relevant families historically used or available:
- Ghidra
- RenderDoc
- TTD
- x64dbg
- ReClass
- Frida
- ApiTrace
- OpenXR tooling
- Python

## Beta / source lineage
Important BF3 historical builds used as candidate-generation sources include:
- PC Jul 13 2011 build `749691`
- PC Jul 27 2011 build `760867`
- Open Beta Sep 22 2011 build `862700`
- PS3 Aug 8 DevKit build `773908`

Open Beta server corpus included `BF.Main_Win32_Final_server.exe` and a very large `.pdb` (~324,021,248 bytes in the historical record).

Use source/PDB/donor data for names, layouts and candidate generation. Retail/runtime proof remains separate.

## Resume preflight identity rule
Before reusing any historical address or injector target, record:
- actual executable/module path
- SHA256 where feasible
- module allocation base
- SizeOfImage
- PE timestamp
- mapped image name
- true runtime RVA

Historical `+0x2A...` labels are not automatically current-file RVAs.
