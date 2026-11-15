> [!IMPORTANT]
> **[TEST BUILDS & DISCUSSION · FLAT2VR DISCORD](https://discord.gg/P4q9zt7ek)**
> Testing, build requests, feedback and discussion happen in the **Flat2VR Modding Discord**. Join the server and find the **Battlefield 3** thread.

![Battlefield 3: VRevamp — Monsterdeadwood VR mods](assets/vr-banner.svg)

# Battlefield 3: VRevamp

[English](README.md) · [Русский](README_RU.md) · [Flat2VR Discord](https://discord.gg/P4q9zt7ek) · [All projects](PORTFOLIO.md)

![Project status](assets/vr-status.svg)

Bring the Battlefield 3 single-player campaign into VR with headset-controlled viewing, tracked weapons, motion-controller input and hands-on interactions. This is Monsterdeadwood’s BF3VR development branch.

**Current documented branch: R59 community preview.**

## Installation

1. Get the current **BF3VR single-player test package** in the Battlefield 3 thread on Flat2VR.
2. Keep your own supported PC copy of Battlefield 3 installed. Extract the complete test package into its own folder.
3. Connect your PC VR headset, activate its OpenXR runtime, then open **RUN.bat**.
4. Keep the launcher open, use the normal campaign menu and load your own save. Follow the package’s CONTROLS.txt for your controller.

Current test-package availability is coordinated in Discord. Use the complete package for your supported game build; this project page is separate from a release download.

## What this project brings to VR

- Stereo VR presentation with tracked head movement and head-relative locomotion.
- Tracked weapon aiming, supporting-hand grip and interaction with movable native props.
- Manual magazine and bolt controls for the supported stock M4A1.
- Four 1× collimators and a 14-setup weapon/sight test deck; availability depends on the mission.
- Crouch/prone controls, in-VR menus and HUD/QTE layers, campaign save preservation.
- Weapon recoil and vibration, close-to-face weapon clearance and reduced visual clutter.

<details>
<summary><b>Controller quick reference</b></summary>

| Input | Action |
| --- | --- |
| Right trigger | Fire |
| Left stick / click | Move / sprint |
| Right stick horizontal | Turn |
| A / B tap / B hold | Jump / crouch / prone |
| X / Y | Reload / cycle test setups; hold Y to restore stock primary |
| Left grip | Support the rifle, handle its supported magazine, or hold a movable prop |
| Right grip / left trigger | Interact / original grenade action |
| Left Menu | Recenter and restore focus to the game |

The complete package control sheet takes precedence for its version and interaction profile.

</details>

## Current status

**Experimental preview.** R59 was exercised in the actual local single-player game with XR Sim: 14 weapon/sight setups, stance changes, grenade return and native save preservation.

- Manual reload coverage is currently scoped to the supported M4A1. Magnified scopes and IRNV remain in progress.
- The full campaign, every QTE/weapon and R59 physical-headset comfort are not fully qualified.

A separate local branch experiments with changing time of day, lighting, clouds, rain, wind, dust and fog. It is not part of the R59 community package.

[Detailed status and validation scope](docs/PROJECT_STATUS.md)

## Testing & feedback

Post in the game’s [Flat2VR thread](https://discord.gg/P4q9zt7ek) with your **mod version, game/store version, headset, OpenXR runtime, GPU, reproduction steps and the package’s diagnostic ZIP**. A short video is helpful for visual or handling problems.

<!-- COMMUNITY_TESTERS_START -->
## ❤️ Community testers — thank you!

These VR projects improve thanks to the people sharing test reports, logs, videos and practical feedback across the portfolio.

alvaro · Arkturus [CODA] · Arkturus Primacronus [HD2M] · Arthur G [ORE] · Bestgamer3 · Chtiblue · creative name [SC℧M] · Derp Dog · DNana51 [R1Δ] · Gritt [F2VR] · headbangerle. · huligan01 · jeremiasadasmki · Kerin\_Serica [1984] · kilo · Lawyer [WYRD] · little\_boxbr · Lord Beardsteak · MeWhenINameMyself · MetalikSix · neoz\_1980 · Notagameaddict · Pelmeschka · Potato Pancake Person · ReseTV · Rusty Gere · SilentBang [LTS] · SilentVortigaunt · Terry · ThE LaNd GuLl · Thomas-3D-VR · Uruz [F2VR] · Willthethrill · wxorys\_ · Xavier H. G.

[Full community credits, games, feedback contributors and testing volunteers](TESTERS.md).

The linked list shows which games each person helped with. Thank you as well to everyone whose reports arrived without a public display name.

<!-- COMMUNITY_TESTERS_END -->

## Other VR mods by Monsterdeadwood

| Game / project | Focus | Visibility |
| --- | --- | --- |
| [Assassin’s Creed VR](https://github.com/Monsterdeadwood/AC1VR) | First-person exploration, climbing and sword interaction | Private |
| [Crysis 2: VRevamp](https://github.com/Monsterdeadwood/C2VR) | Nanosuit combat, physical interaction and spatial UI | Public |
| [Star Wars: The Force Unleashed II VR](https://github.com/Monsterdeadwood/TFU2VR) | Dual lightsabers, independent telekinesis and Force powers | Public |
| [NOVA · CS:GO Legacy VR](https://github.com/Monsterdeadwood/CSGOVR) | CS:GO Legacy local matches with motion controls | Public |
| [TimeShift VR](https://github.com/Monsterdeadwood/TimeShiftVR) | Time powers, nine weapons and roomscale posture | Public |
| [You Are Empty: Absolute Edition VR](https://github.com/Monsterdeadwood/YouAreEmptyAEVR) | Absolute Edition VR, weapons and hand interaction | Public |
| [Alone in the Dark 2008 VR](https://github.com/Monsterdeadwood/AloneInTheDark2008VR) | Survival-horror VR and held-item interaction | Public |
| [Rainbow Six Siege VR](https://github.com/Monsterdeadwood/SiegeVR) | Legacy Siege stereo and tracked weapon handling | Public |
| [Burnout Paradise Remastered VR](https://github.com/Monsterdeadwood/BUrnOutPvr) | Stereo driving, vehicle menus and native effects | Public |
| [Titanfall 1 VR](https://github.com/Monsterdeadwood/Titanfall1VR) | Pilot combat and Titan cockpit VR | Public |
| [Metro 2033 VR](https://github.com/Monsterdeadwood/Metro2033VR) | Original Metro VR and native physics experiments | Public |
| [Insurgency VR](https://github.com/Monsterdeadwood/InsurgencyVR) | Early VR integration research | Private |
| [Counter-Strike: Source VR](https://github.com/Monsterdeadwood/CSSVR) | Counter-Strike: Source VR development | Private |

Private repository links are available to invited collaborators. Public project pages are marked above.

## Credits & development notes

Project maintained by [Monsterdeadwood](https://github.com/Monsterdeadwood). This is an independent fan VR project; you need your own supported copy of the original game.

[Previous repository overview, preserved as history](README_RESEARCH_ARCHIVE.md).

Documentation reviewed: **14 November 2026**.
