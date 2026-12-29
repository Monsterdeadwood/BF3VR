> [!IMPORTANT]
> **[Campaign OpenXR ZIP](https://github.com/Monsterdeadwood/BF3VR/releases/download/campaign-openxr-20261207/BF3VR_CAMPAIGN_OPENXR_UPDATE_20261207.zip)** · **[Venice Unleashed PvP R27e launcher](https://github.com/Monsterdeadwood/BF3VR-PvP/releases/download/r27e/BF3VR_Launcher_R27e.exe)**
>
> [Campaign notes](https://github.com/Monsterdeadwood/BF3VR/releases/tag/campaign-openxr-20261207) · [PvP setup and known issue](https://github.com/Monsterdeadwood/BF3VR-PvP/releases/tag/r27e) · [Flat2VR Discord](https://discord.gg/P4q9zt7ek)

<p align="center">
  <img src="assets/vr-banner.png" alt="Battlefield 3: VRevamp" width="900">
</p>

# Battlefield 3: VRevamp

[Flat2VR Discord](https://discord.gg/P4q9zt7ek) · [All projects](PORTFOLIO.md)

![Project status](assets/vr-status.svg)

A VR mod preview for the original Battlefield 3 single-player campaign on PC, with stereo rendering, head tracking, controller-directed aiming and a supporting-hand grip. Separate development builds explore physical weapon handling, body storage and changing weather.

The notes below record the earlier R59 community preview and the R64–R69 interaction experiments.

## Installation

- **Campaign** uses Battlefield 3 1.6.0.0 on EA App. Extract the Campaign ZIP and open **`RUN.bat`**.
- **Venice Unleashed PvP R27e** requires Battlefield 3 Steam Premium and a VU account. Save **BF3VR_Launcher_R27e.exe** in a writable folder and run it. The launcher prepares the VR mod.

Each package includes its own launch and control instructions. Use the supported game build and your PC OpenXR runtime.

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
- R59 covers the campaign. The current Venice Unleashed preview uses the separate PvP package linked above.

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

[All projects by MonsterDeadWood](https://github.com/Monsterdeadwood?tab=repositories) · Each download opens the latest release for that game.

| Game | What to try | Release |
| --- | --- | --- |
| [Alone in the Dark (2008) VR](https://github.com/Monsterdeadwood/AloneInTheDark2008VR) | Hand contact, doors and close combat in the GOG edition. | [Download](https://github.com/Monsterdeadwood/AloneInTheDark2008VR/releases/latest) |
| [American McGee’s Alice OpenXR](https://github.com/Monsterdeadwood/American-McGees-Alice-OpenXR) | Explore Wonderland in stereo with motion controls. | [Download](https://github.com/Monsterdeadwood/American-McGees-Alice-OpenXR/releases/latest) |
| [Assassin’s Creed VR](https://github.com/Monsterdeadwood/AC1VR) | The original campaign, first-person climbing and weapon handling. | [Download](https://github.com/Monsterdeadwood/AC1VR/releases/latest) |
| [Assassin’s Creed II VR](https://github.com/Monsterdeadwood/AC2VR) | Climb the rooftops of Venice, swim and fight with tracked hands. | [Download](https://github.com/Monsterdeadwood/AC2VR/releases/latest) |
| [Battlefield 3 VR · Multiplayer](https://github.com/Monsterdeadwood/BF3VR-PvP) | Host or join matches in Venice Unleashed. | [Download](https://github.com/Monsterdeadwood/BF3VR-PvP/releases/latest) |
| [Battlefield 3 VRevamp](https://github.com/Monsterdeadwood/Battlefield-3-VRevamp) | Choose between the campaign and multiplayer builds. | [Download](https://github.com/Monsterdeadwood/Battlefield-3-VRevamp/releases/latest) |
| [Burnout Paradise Remastered VR](https://github.com/Monsterdeadwood/BUrnOutPvr) | Cockpit view, steering and boost in Paradise City. | [Download](https://github.com/Monsterdeadwood/BUrnOutPvr/releases/latest) |
| [Counter-Strike: Global Offensive VR](https://github.com/Monsterdeadwood/CSGOVR) | CS:GO Legacy with bots, weapon handling and private matches. | [Download](https://github.com/Monsterdeadwood/CSGOVR/releases/latest) |
| [Crysis 2 VRedux VR](https://github.com/Monsterdeadwood/C2VR) | Telekinesis, weapon handling and time-of-day transitions. | [Download](https://github.com/Monsterdeadwood/C2VR/releases/latest) |
| [INSIDE VR](https://github.com/Monsterdeadwood/INSIDEVR) | A first-person perspective on Playdead’s world. | [Download](https://github.com/Monsterdeadwood/INSIDEVR/releases/latest) |
| [LIMBO VR](https://github.com/Monsterdeadwood/LIMBOVR) | OpenXR and a portable launcher for the original PC game. | [Download](https://github.com/Monsterdeadwood/LIMBOVR/releases/latest) |
| [Metro 2033 VR](https://github.com/Monsterdeadwood/Metro2033VR) | The original 2010 campaign with VR weapons and movement. | [Download](https://github.com/Monsterdeadwood/Metro2033VR/releases/latest) |
| [MORDHAU VR](https://github.com/Monsterdeadwood/MordhauVR) | Practice melee combat with a bot on PC. | [Download](https://github.com/Monsterdeadwood/MordhauVR/releases/latest) |
| [Rainbow Six Siege VR](https://github.com/Monsterdeadwood/SiegeVR) | Shadow Legacy with solo PvE and LAN PvE or PvP. | [Download](https://github.com/Monsterdeadwood/SiegeVR/releases/latest) |
| [Rainbow Six Siege VR · Chimera](https://github.com/Monsterdeadwood/SiegeVR-Chimera) | A separate PC launcher for build 11726982 and an experimental Quest 3 helper. | [Download](https://github.com/Monsterdeadwood/SiegeVR-Chimera/releases/latest) |
| [Rainbow Six Vegas VR](https://github.com/Monsterdeadwood/Vegas1VR) | Play the 2006 game’s Mexico missions with tracked controls. | [Download](https://github.com/Monsterdeadwood/Vegas1VR/releases/latest) |
| [Shadowrun (2007) VR](https://github.com/Monsterdeadwood/ShadowrunVR) | Stereo rendering, tracked weapons and controller-driven buy menus. | [Download](https://github.com/Monsterdeadwood/ShadowrunVR/releases/latest) |
| [Splinter Cell Double Agent VR · PC](https://github.com/Monsterdeadwood/DoubleAgentPCVR) | The GOG Next Gen campaign with first-person stealth and two-handed rifle control. | [Download](https://github.com/Monsterdeadwood/DoubleAgentPCVR/releases/latest) |
| [Splinter Cell Double Agent VR · Xbox](https://github.com/Monsterdeadwood/DoubleAgentVR) | Play the original Xbox campaign on PC using your own disc image. | [Download](https://github.com/Monsterdeadwood/DoubleAgentVR/releases/latest) |
| [Star Wars: The Force Unleashed II VR](https://github.com/Monsterdeadwood/TFU2VR) | Tracked lightsabers and Force Grip. | [Download](https://github.com/Monsterdeadwood/TFU2VR/releases/latest) |
| [TimeShift VR](https://github.com/Monsterdeadwood/TimeShiftVR) | Slow, stop and reverse time in the single-player campaign. | [Download](https://github.com/Monsterdeadwood/TimeShiftVR/releases/latest) |
| [Titanfall 1 VR](https://github.com/Monsterdeadwood/Titanfall1VR) | Pilot movement and Titan cockpits using R1Delta. | [Download](https://github.com/Monsterdeadwood/Titanfall1VR/releases/latest) |
| [You Are Empty VRedux](https://github.com/Monsterdeadwood/YouAreEmptyAEVR) | The original campaign with atmospheric changes and OpenXR support. | [Download](https://github.com/Monsterdeadwood/YouAreEmptyAEVR/releases/latest) |
