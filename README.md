> [!IMPORTANT]
> **[TEST BUILDS & DISCUSSION · FLAT2VR DISCORD](https://discord.gg/P4q9zt7ek)**
> Testing, build requests, feedback and discussion happen in the **Flat2VR Modding Discord**. Join the server and find the **Battlefield 3** thread.

<p align="center">
  <img src="assets/vr-banner.png" alt="Battlefield 3: VRevamp" width="900">
</p>

# Battlefield 3: VRevamp

[Flat2VR Discord](https://discord.gg/P4q9zt7ek) · [All projects](PORTFOLIO.md)

![Project status](assets/vr-status.svg)

A VR mod preview for the original Battlefield 3 single-player campaign on PC, with stereo rendering, head tracking, controller-directed aiming and a supporting-hand grip. Separate development builds explore physical weapon handling, body storage and changing weather.

**Current documented branch: R59 community preview / R69 internal interaction tests.**

## Installation

| Package | Purpose | Supported game |
| --- | --- | --- |
| **R59** | Documented single-player community preview; request the complete package on Flat2VR. | Supported original Battlefield 3 PC installation; use the package matching your executable. |
| **R64–R69** | Internal interaction work; these results do not replace the R59 package. | Local exact-target campaign tests with XR Sim; availability is coordinated separately. |

1. Keep your own supported PC copy of Battlefield 3 installed and confirm its normal campaign starts.
2. Get the full **BF3VR single-player test package** from the **Battlefield 3** thread in [Flat2VR Discord](https://discord.gg/P4q9zt7ek). Confirm the package version before following its instructions.
3. Extract the complete mod folder into its own location. Keep its application, runtime and configuration folders together.
4. Connect PC VR, activate the OpenXR runtime you use, then run the package’s **RUN.bat**. Keep its launcher open.
5. In R59, keep BF3 in the foreground, open **Campaign → Continue** and load your own checkpoint. Read **CONTROLS.txt** and **KNOWN_ISSUES.txt** from that same package.
6. After testing, exit BF3 normally and send the newest support ZIP from **SEND_TO_DISCORD** with your feedback.

Current test-package availability is coordinated in Discord. Use the complete package for your supported game build; this project page is separate from a release download.

## R59 preview: what you can test

- Stereo campaign viewing, 6DoF head movement and head-relative walking/sprinting.
- Aim the tracked weapon directly; hold the fore-end with the other hand to support it.
- Manual magazine removal, spare magazine at the left hip, insertion and bolt action on the supported stock M4A1.
- EOTech, Kobra, RX01 and PK-AS 1× reticles, plus a 14-setup weapon/sight test deck using the mission’s loaded resources.
- Pull, hold and release movable props with the free left grip.
- Crouch/prone controls, VR menu and HUD/QTE display, original campaign saves and ordinary keyboard/mouse input.
- Shot-driven weapon recoil and controller vibration, with reduced camera tilt, dirt overlay and stereo bloom.

<details>
<summary><b>R59 controls — Touch-style reference</b></summary>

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

This table is for R59. Later internal candidates remap some controls. There is no ADS button: aim by bringing the tracked sight to your eye. Use the interaction-profile bindings supplied with your package.

</details>

<details>
<summary><b>R59: manual reload on the supported M4A1</b></summary>

1. Grip the magazine with your left hand, pull it down, then release it.
2. Reach beside your left hip and squeeze the left grip to take a fresh magazine.
3. Match its angle to the magazine well, insert it and release the grip.
4. If the rifle ran empty, grip the bolt/slide area above the receiver, pull it back along the rifle and let go.
5. Aim the tracked rifle and fire. For a steady two-handed grip, hold the left grip near the fore-end.

This is the supported stock-rifle path in the R59 preview. Other weapons and internal interaction prototypes have different coverage.

</details>

## Latest development: hands, carrying and physical pickups

The following results belong to separate internal candidates. Ask in Discord which build is currently available for testing.

| Work | What has been demonstrated | Current boundary |
| --- | --- | --- |
| **R64 — menus and gameplay transitions** | Native pause/resume, checkpoint reload, hand/weapon rebinding and firing through the game’s input. | Tested in the local campaign with XR Sim; all QTEs and missions remain open. |
| **R65–R66 — carry and hand transfer** | Stow/draw the current weapon and transfer the same weapon between hands while retaining ammunition. | Hand alignment and body interaction are being reworked after gameplay feedback. Persistent multiweapon holsters are unfinished. |
| **R68–R69 — physical ground weapons** | Drop and recover a weapon with its ammunition; pull with either hand, take with the other hand’s grip, then fire. | Controlled M4A1 and Mk11 tests in the real game with XR Sim. The new interaction is default-off outside the internal test. |

### Next priorities

- Comfortable independent hands, consistent contact with held objects and better sight-to-eye clearance.
- Two universal weapon slots and reliable ground/enemy pickups; extra RPG/grenade body locations come later.
- Left-hand support/reload, broader weapon and campaign coverage, and physical-headset testing.
- Integration of the separate time-of-day and atmosphere work, followed by further trigger/shot feedback and enemy-reaction work.

## Current status

**Experimental preview.** R59 was checked in the original local campaign with XR Sim: 14 weapon/sight setups, stance changes, grenade return and native save preservation.

- R59 manual reload is limited to the supported stock M4A1. Magnified scopes and IRNV are unfinished.
- New hand/body interaction is being reworked. Left-primary reload/support and persistent visible multiweapon holsters are not complete; manual magazine interaction is disabled in the current internal ownership work.
- R69 pickup coverage is limited to two controlled weapons. Natural enemy drops, compound kits and general held-object/hand contact still need validation.
- Full campaign/QTE/vehicle coverage, current physical-headset acceptance and production headset FPS remain open. Simulator success is scoped to the scenarios tested.
- The documented test package is campaign-only. A working VR multiplayer/Venice Unleashed build is not included.

R64–R69 are separate internal candidates. R69’s new pull/take interaction is default-off outside its bounded test and has not replaced the R59 community package.

Time-of-day, lighting, clouds, rain, wind, dust and fog are separate atmosphere experiments. Some effects have earlier local checks, but the complete randomized weather cycle is not yet integrated or qualified as one playable feature.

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

## Credits & development notes

Project maintained by [Monsterdeadwood](https://github.com/Monsterdeadwood). This is an independent fan VR project; you need your own supported copy of the original game.

[Previous repository overview, preserved as history](README_RESEARCH_ARCHIVE.md).

Documentation reviewed: **15 November 2026**.

## Other VR mods

More PCVR projects by MonsterDeadWood.

| Game | What to look for |
| --- | --- |
| [Alone in the Dark (2008) VR](https://github.com/Monsterdeadwood/AloneInTheDark2008VR) | Tracked flashlight, item handling and stereo rendering. |
| [American McGee’s Alice OpenXR](https://github.com/Monsterdeadwood/American-McGees-Alice-OpenXR) | Wonderland in stereo and a stained-glass launcher for campaign presets. |
| [Assassin’s Creed 1 VR](https://github.com/Monsterdeadwood/AC1VR) | Altaïr’s movement, first-person views and cinematic experiments. |
| [Burnout Paradise Remastered VR](https://github.com/Monsterdeadwood/BUrnOutPvr) | Stereo driving, VR camera and controller input for steering and boost. |
| [CS:GO Legacy VR](https://github.com/Monsterdeadwood/CSGOVR) | Windows launcher, bot matches, LAN play and tracked weapon handling. |
| [Counter-Strike: Source VR](https://github.com/Monsterdeadwood/CSSVR) | Early research into stereo rendering and head tracking. |
| [Crysis 2 VR](https://github.com/Monsterdeadwood/C2VR) | Tracked weapon handling, telekinesis and time-of-day transitions. |
| [Insurgency VR](https://github.com/Monsterdeadwood/InsurgencyVR) | Early PCVR research project. |
| [Metro 2033 (2010) VR](https://github.com/Monsterdeadwood/Metro2033VR) | The original PC release with VR weapon and physics experiments. |
| [Rainbow Six Siege VR](https://github.com/Monsterdeadwood/SiegeVR) | Shadow Legacy PCVR alpha with a Windows launcher, solo PvE and LAN testing. |
| [Shadowrun (2007) VR](https://github.com/Monsterdeadwood/ShadowrunVR) | Experimental OpenXR stereo, tracked weapons and controller-driven buy menus. |
| [Splinter Cell: Double Agent VR](https://github.com/Monsterdeadwood/DoubleAgentVR) | Original Xbox campaign, OpenXR and a launcher that imports your disc image. |
| [Star Wars: The Force Unleashed II VR](https://github.com/Monsterdeadwood/TFU2VR) | Tracked lightsabers and Force-grab experiments. |
| [TimeShift VR](https://github.com/Monsterdeadwood/TimeShiftVR) | Slow, stop and reverse time from the VR controllers. |
| [Titanfall 1 VR](https://github.com/Monsterdeadwood/Titanfall1VR) | Pilot gameplay and Titan cockpits, using the R1Delta launcher. |
| [You Are Empty VRedux](https://github.com/Monsterdeadwood/YouAreEmptyAEVR) | A rework of the original game with an OpenXR playtest and atmospheric changes. |
