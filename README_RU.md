> [!IMPORTANT]
> **[ТЕСТИРОВАНИЕ И ОБСУЖДЕНИЕ · FLAT2VR DISCORD](https://discord.gg/P4q9zt7ek)**
> Тестирование, запрос сборок, отзывы и обсуждение проходят в **Flat2VR Modding Discord**. Перейди на сервер и найди тему **Battlefield 3**.

![Battlefield 3: VRevamp — Monsterdeadwood VR mods](assets/vr-banner.svg)

# Battlefield 3: VRevamp

[English](README.md) · [Русский](README_RU.md) · [Flat2VR Discord](https://discord.gg/P4q9zt7ek) · [All projects](PORTFOLIO.md)

![Project status](assets/vr-status.svg)

VR-мод одиночной кампании Battlefield 3: обзор движением шлема, оружие и руки от контроллеров и взаимодействие с игровыми предметами. Здесь развивается ветка BF3VR Monsterdeadwood.

**Текущая описанная ветка: R59 community preview.**

## Установка

1. Возьми актуальную **тестовую сборку BF3VR для одиночной кампании** в теме Battlefield 3 на Flat2VR.
2. Сохрани установленной свою поддерживаемую PC-версию Battlefield 3. Распакуй тестовый пакет целиком в отдельную папку.
3. Подключи PC VR-шлем, включи его OpenXR runtime и запусти **RUN.bat**.
4. Оставь окно запуска открытым и загрузи своё сохранение через обычное меню кампании. Раскладка контроллера находится в CONTROLS.txt сборки.

Доступность актуальных тестовых пакетов уточняется в Discord. Нужен полный пакет для поддерживаемой версии игры; страница проекта сама по себе не является скачиваемым релизом.

## Что есть в проекте

- Стереоизображение, движение головы и перемещение относительно направления шлема.
- Прицеливание оружием от контроллера, поддержка второй рукой и взаимодействие с игровыми предметами.
- Ручные действия с магазином и затвором поддерживаемого штатного M4A1.
- Четыре коллиматора 1× и 14 тестовых сочетаний оружия и прицелов; доступность зависит от миссии.
- Приседание и положение лёжа, меню и HUD/QTE в VR, сохранение прогресса кампании.
- Отдача и вибрация, ограничение приближения оружия к лицу и уменьшение визуальных помех.

<details>
<summary><b>Краткое управление</b></summary>

| Действие / кнопка | Назначение |
| --- | --- |
| Right trigger | Огонь |
| Left stick / click | Движение / бег |
| Right stick horizontal | Поворот |
| A / B tap / B hold | Прыжок / присесть / лечь |
| X / Y | Перезарядка / тестовые наборы; удерживать Y — штатное оружие |
| Left grip | Поддержка винтовки, работа с поддерживаемым магазином или захват предмета |
| Right grip / left trigger | Взаимодействие / штатная граната |
| Left Menu | Сброс камеры и возврат фокуса игре |

Полная инструкция управления в конкретной сборке учитывает её версию и профиль контроллеров.

</details>

## Текущий статус

**Экспериментальная сборка.** R59 проверена в настоящей игре через XR Sim: 14 наборов оружия и прицелов, смена позы, возврат после гранаты и сохранение прогресса.

- Ручная перезарядка пока ограничена поддерживаемым M4A1. Увеличивающая оптика и IRNV ещё в работе.
- Вся кампания, все QTE и виды оружия, а также удобство R59 в физическом шлеме ещё не проверены полностью.

Отдельная локальная ветка исследует смену суток, света, облаков, дождя, ветра, пыли и тумана. Она не входит в общественную сборку R59.

[Подробный статус и область проверки](docs/PROJECT_STATUS.md)

## Тестирование и отзывы

Напиши в [тему игры на Flat2VR](https://discord.gg/P4q9zt7ek): укажи **версию мода, игру/магазин, шлем, OpenXR runtime, GPU, шаги воспроизведения и диагностический ZIP сборки**. Для проблем изображения или управления полезно короткое видео.

<!-- COMMUNITY_TESTERS_START -->
## ❤️ Спасибо нашим тестерам!

Эти VR-проекты становятся лучше благодаря людям, которые присылают отчёты, логи, видео и практические отзывы по разным играм.

alvaro · Arkturus [CODA] · Arkturus Primacronus [HD2M] · Arthur G [ORE] · Bestgamer3 · Chtiblue · creative name [SC℧M] · Derp Dog · DNana51 [R1Δ] · Gritt [F2VR] · headbangerle. · huligan01 · jeremiasadasmki · Kerin\_Serica [1984] · kilo · Lawyer [WYRD] · little\_boxbr · Lord Beardsteak · MeWhenINameMyself · MetalikSix · neoz\_1980 · Notagameaddict · Pelmeschka · Potato Pancake Person · ReseTV · Rusty Gere · SilentBang [LTS] · SilentVortigaunt · Terry · ThE LaNd GuLl · Thomas-3D-VR · Uruz [F2VR] · Willthethrill · wxorys\_ · Xavier H. G.

[Полные благодарности: игры, авторы отзывов, совместная работа и добровольцы](TESTERS.md).

В полном списке указано, с какими играми помогал каждый участник. Спасибо также всем, чьи отчёты пришли без публичного ника.

<!-- COMMUNITY_TESTERS_END -->

## Другие мои VR-моды

| Игра / проект | Направление | Доступ |
| --- | --- | --- |
| [Assassin’s Creed VR](https://github.com/Monsterdeadwood/AC1VR) | Обзор от первого лица, лазание и меч | Закрытый |
| [Crysis 2: VRevamp](https://github.com/Monsterdeadwood/C2VR) | Нанокостюм, физическое взаимодействие и интерфейс | Открытый |
| [Star Wars: The Force Unleashed II VR](https://github.com/Monsterdeadwood/TFU2VR) | Два световых меча, телекинез каждой рукой и Сила | Открытый |
| [NOVA · CS:GO Legacy VR](https://github.com/Monsterdeadwood/CSGOVR) | Локальные матчи CS:GO Legacy с VR-управлением | Открытый |
| [TimeShift VR](https://github.com/Monsterdeadwood/TimeShiftVR) | Управление временем, девять видов оружия и позы | Открытый |
| [You Are Empty: Absolute Edition VR](https://github.com/Monsterdeadwood/YouAreEmptyAEVR) | Absolute Edition в VR, оружие и взаимодействие | Открытый |
| [Alone in the Dark 2008 VR](https://github.com/Monsterdeadwood/AloneInTheDark2008VR) | VR-хоррор и взаимодействие с предметами | Открытый |
| [Rainbow Six Siege VR](https://github.com/Monsterdeadwood/SiegeVR) | Стерео и оружие от контроллеров в старой Siege | Открытый |
| [Burnout Paradise Remastered VR](https://github.com/Monsterdeadwood/BUrnOutPvr) | Стереовождение, меню автомобилей и эффекты | Открытый |
| [Titanfall 1 VR](https://github.com/Monsterdeadwood/Titanfall1VR) | Бой пилота и кабины титанов | Открытый |
| [Metro 2033 VR](https://github.com/Monsterdeadwood/Metro2033VR) | Оригинальная Metro в VR и нативная физика | Открытый |
| [Insurgency VR](https://github.com/Monsterdeadwood/InsurgencyVR) | Начальная подготовка VR-интеграции | Закрытый |
| [Counter-Strike: Source VR](https://github.com/Monsterdeadwood/CSSVR) | Разработка VR для Counter-Strike: Source | Закрытый |

Ссылки на закрытые репозитории доступны приглашённым участникам. Открытые страницы отмечены в таблице.

## Авторство и заметки разработки

Проект ведёт [Monsterdeadwood](https://github.com/Monsterdeadwood). Это независимый фанатский VR-проект; нужна собственная поддерживаемая копия оригинальной игры.

[Прежний обзор репозитория, сохранённый как история](README_RESEARCH_ARCHIVE.md).

Описание сверено: **14 ноября 2026 года**.
