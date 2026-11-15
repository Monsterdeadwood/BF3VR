# Battlefield 3: VRevamp — project status

[← Project page](../README.md) · [Flat2VR testing & discussion](https://discord.gg/P4q9zt7ek)

Reviewed **15 November 2026**. Documented branch: **R59 community preview / R69 internal interaction tests**.

## What has been checked

- R59 was checked in the original local campaign with XR Sim: 14 weapon/sight setups, stance changes, grenade return and native save preservation.
- The R59 community-preview archive passed relocation, file-manifest and RUN.bat checks.
- R64 qualified native pause/resume, checkpoint reload, actor rebinding, firing and owned shutdown in a complete local XR Sim cycle.
- R65/R66 demonstrated current-weapon stow/draw and hand transfer while preserving ammunition, with scoped native GPU evidence.
- Gameplay feedback rejected the R66 hand/body experience: left-hand pose, free-hand pull, body inventory and sight clearance remain under rework. Mechanical R66 checks are preserved without treating them as final acceptance.
- R68 qualified the original physical drop/pickup/ammunition round trip on M4A1 and Mk11.
- R69 demonstrated left-pull/right-take/fire and right-pull/left-take/fire using actual XR Sim grip/trigger input, native physics and inventory on controlled M4A1/Mk11 fixtures.

## Current limits

- R59 manual reload is limited to the supported stock M4A1. Magnified scopes and IRNV are unfinished.
- New hand/body interaction is being reworked. Left-primary reload/support and persistent visible multiweapon holsters are not complete; manual magazine interaction is disabled in the current internal ownership work.
- R69 pickup coverage is limited to two controlled weapons. Natural enemy drops, compound kits and general held-object/hand contact still need validation.
- Full campaign/QTE/vehicle coverage, current physical-headset acceptance and production headset FPS remain open. Simulator success is scoped to the scenarios tested.
- The documented test package is campaign-only. A working VR multiplayer/Venice Unleashed build is not included.

## Separate experimental work

- R64–R69 are separate internal candidates. R69’s new pull/take interaction is default-off outside its bounded test and has not replaced the R59 community package.
- Time-of-day, lighting, clouds, rain, wind, dust and fog are separate atmosphere experiments. Some effects have earlier local checks, but the complete randomized weather cycle is not yet integrated or qualified as one playable feature.

## Build access

Ask for the current complete test package in the game’s Flat2VR thread. A local build record does not by itself mean a file has been uploaded to this repository’s Releases.

## Documentation basis

This overview was reconciled against the project’s recorded package notes and validation records. The following names identify the records reviewed; they are not download links:

- `BF3VR_R59_COMMUNITY_20261113.json`
- `R59 CONTROLS.txt / KNOWN_ISSUES.txt`
- `BF3VR_R64_NATIVE_UI_CONTEXT_20261115.json`
- `BF3VR_R65_BODY_CARRY_20261115.json`
- `BF3VR_R66_HAND_TRANSFER_20261115.json`
- `R66 user_feedback.json (interaction rework)`
- `BF3VR_R68_NATIVE_ITEM_ROUNDTRIP_20261115.json`
- `BF3VR_R69_SYMMETRIC_WORLD_PICKUP_20261115.json`
- `BF3_ATMOSPHERE_NATIVE_CONTROLS_20261114.json`

Game execution, simulator validation and physical-headset feedback are reported separately above. Features from a separate experimental branch are identified explicitly.

## Кратко по-русски

Одиночная кампания Battlefield 3 в стерео VR: обзор шлемом, оружие от контроллеров, поддержка второй рукой и взаимодействие с предметами. В VRevamp также развиваются физическое обращение с оружием, переноска и меняющаяся атмосфера мира.

- Ручная перезарядка R59 ограничена поддерживаемым штатным M4A1. Увеличивающая оптика и IRNV не завершены.
- Новое взаимодействие рук и тела перерабатывается. Перезарядка/поддержка левой основной рукой и постоянные видимые кобуры нескольких видов оружия не завершены; ручные магазины выключены в текущей внутренней работе над владением оружием.
- Подбор R69 проверен на двух контролируемых видах оружия. Естественные выпадения у врагов, составные комплекты и общие контакты рук/предметов ещё требуют проверки.
- Вся кампания, QTE и техника, принятие текущего варианта в физическом шлеме и реальный FPS ещё открыты. Успех симулятора относится к проверенным сценариям.
- Описанный тестовый пакет рассчитан на кампанию. Готовая VR-сборка мультиплеера/Venice Unleashed в него не входит.
