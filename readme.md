# Yuri Sakazaki (KOF'98)

**The King of Fighters '98** character for M.U.G.E.N 1.0 / 1.1 Beta 1

---

## Introduction

**Yuri Sakazaki** (坂崎 百合, Sakazaki Yuri) is a character from SNK's *The King of Fighters* series. She is the younger sister of Ryo Sakazaki and daughter of Takuma Sakazaki, practitioners of the Kyokugenryu (Art of Extreme Limits) martial arts style. Yuri is known for her energetic personality, cheerful demeanor, and her determination to prove herself as a capable fighter despite her family's protective nature.

### Original Creator

- **Character origin**: SNK (Shin Nihon Kikaku)
- **M.U.G.E.N edit**: H" (Ver. 1.00)
- **Source game**: The King of Fighters '98

### Character Storyline

Yuri Sakazaki first appeared in *Art of Fighting* (1992) as a kidnapped character whom Ryo must rescue. She later became a playable fighter in *Art of Fighting 2* and joined the *King of Fighters* series from KOF '94 onward. In KOF '98, Yuri is a member of the Women Fighters Team alongside King and Mai Shiranui. She fights to demonstrate that Kyokugenryu is not just for men and to show her brother and father that she can hold her own. Her moveset blends Kyokugenryu techniques with her own variations, including projectile attacks (Ko Ou Ken, Raioh-Ken), command moves (Tsubame Yoku), and powerful super moves like the Haou Shou Ko Ken and Hien Hou Ou Kyaku.

---

## Documentation Index

| Document | Description |
|----------|-------------|
| [docs/TRANSLATION.md](docs/TRANSLATION.md) | Japanese-to-English translation table for CNS, CMD, DEF, and config comments |
| [docs/log.md](docs/log.md) | Creator update history and development journal |
| [Readme_ENG.txt](Readme_ENG.txt) | Original English move list and system notes |

---

## System Architecture Analysis

### Fight Mode Overview

This character implements the **King of Fighters '98** system with two selectable grooves:

- **Advanced Mode** (アドヴァンストモード): Power gauge system with running, back step, emergency evade, guard cancel, and MAX mode
- **Extra Mode** (エクストラモード): Charge-based power system with ground step, dodge, and different super art availability

Mode selection occurs during character select (var(30) = -1) or can be fixed via `KOF98-common.cns` Statedef 5900.

### Character Variants

- **Normal Yuri** (表ユリ): var(19) = 0 — Uses Ko Ou Ken, Raioh-Ken, Hien Shippu Ken, Hien Senpuu Kyaku, Kuuga, Ura Kuuga, Hien Rekkou
- **Another Yuri** (裏ユリ): var(19) = 1 — Uses Saiha, Hyakuretsu Binta, Metsuki Zan Kuuga. Select by holding Start during character select (palettes 7–12)

### File Architecture

| File | Purpose |
|------|---------|
| `yuri_kof98hh.def` | Character definition, palette mapping, file references |
| `kof98_yuri-C.txt` | Constants: [Data], [Size], [Velocity], [Movement], variable table |
| `kof98_yuri-N.cns` | Normal states: dash, back step, jump, basic attacks, guards |
| `kof98_yuri-S.cns` | Special arts: Ko Ou Ken, Raioh-Ken, Saiha, Hien Shippu Ken, Hien Senpuu Kyaku, Kuuga, Hyakuretsu Binta |
| `kof98_yuri-H.cns` | Hyper/Super arts: Hien Hou Ou Kyaku, Haou Shou Ko Ken, Hien Rekkou, Metsuki Zan Kuuga |
| `KOF98-common.cns` | Shared KOF98 system: jump types, guard, stun, power gauge, mode selection |
| `config.txt` | Statedef 5900: mode setting, victory screen, power gauge position, Mugen version |
| `kof98_yuri.cmd` | Command definitions and state entry (Statedef -1) |
| `kof98_yuri.air` | Animation definitions (basic actions, attacks, specials) |

### Special Skills

| Skill | State | Mode | Description |
|-------|-------|------|--------------|
| Ko Ou Ken (虎煌拳) | 1000/1010 | Normal | Projectile fireball |
| Raioh-Ken (雷煌拳) | 1200/1210 | Normal | Ground projectile |
| Hien Shippu Ken (飛燕疾風拳) | 1500/1510 | Normal | Rush punch |
| Hien Senpuu Kyaku (飛燕旋風脚) | 1600/1610 | Normal | Spinning kick |
| Saiha (砕破) | 1300/1310 | Another | Overhead slash |
| Kuuga (空牙) | 1100/1110 | Normal | Uppercut |
| Ura Kuuga (裏空牙) | 1150 | Normal | Double uppercut (during Kuuga) |
| Hyakuretsu Binta (百烈びんた) | 1400/1450 | Another | Slap rush |
| Hien Hou Ou Kyaku (飛燕鳳凰脚) | 3000–3060 | Both | Super multi-kick |
| Haou Shou Ko Ken (覇王翔吼拳) | 3200–3220 | Both | Super projectile |
| Hien Rekkou (飛燕烈孔) | 3300/3350 | Normal | Super rush |
| Metsuki Zan Kuuga (滅鬼斬空牙) | 3100/3150 | Another | Super uppercut |

### Animation Counterpart Mapping

| Animation ID | Description | Related States |
|--------------|-------------|----------------|
| 0–12 | Stand, turn, crouch transitions | Stand, crouch |
| 20–21 | Walk, back walk | Movement |
| 40–53 | Jump (neutral, fwd, back, small, medium, large) | Jump start |
| 100–111 | Dash, back step, front step | Movement |
| 120–122 | Guard (stand, crouch, air) | Guard states |
| 200–245 | Basic attacks (stand, crouch) | Normal attacks |
| 500–510 | Strike attack (ground, air) | Blowback |
| 600–645 | Jump attacks | Jump normals |
| 700–705 | Tsubame Yoku (command move) | Special |
| 800–900 | Throws (Oni Harite, Silent Throw, Tsubame Otoshi) | Throws |
| 1000–1610 | Special arts | Special states |
| 3000–3350 | Super arts | Hyper states |

### Variable Reference (var)

- **var(10)**: Input buffer / CPU move selection
- **var(11)**: Escape attack flag
- **var(19)**: Mode (0: Normal, 1: Another)
- **var(30)**: System (1: Advanced, 2: Extra)
- **var(40)**: Cancel type (1: dash, 2: special, 3: super cancel)
- **var(47)**: MAX mode (0: off, 1: on)
- **var(59)**: CPU flag

---

## License

This character is released under the **Creative Circle License** (創作サークルライセンス) as an edit of the original SNK character.

- **Modification**: Allowed. Feel free to edit, modify, and adapt.
- **Redistribution**: Permitted with credit to the original creator (H").
- **Commercial use**: Subject to SNK's original character rights; this edit is for non-commercial/fan use.

*Original creator's note: 当然のことながら改変改造等はお好きなように。 (Of course, feel free to modify and edit as you like.)*

---

*For translation tables and creator logs, see the [docs](docs/) folder.*
