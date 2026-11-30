# FMP_SchoolRuns — Kindergarten Attendance Management / 幼稚園登降園管理システム

A 4D (21.2) port of the Claris FileMaker sample app
[0136 — 幼稚園登降園管理システム](https://content.claris.com/japps/0136)
(kindergarten arrival/departure management), rebuilt as a modern 4D project
using ORDA, entity-selection list boxes and XLIFF localisation (English +
Japanese).

Porta para 4D (21.2) do aplicativo de exemplo em FileMaker da Claris
(gerenciamento de entrada/saída de jardim de infância), reconstruído como um
projeto 4D moderno com ORDA, list boxes orientadas a entity selections e
localização XLIFF (inglês + japonês).

---

## Screenshots / Telas

| Home (ja) | Home (en) |
| --- | --- |
| ![Home ja](docs/images/home-ja.png) | ![Home en](docs/images/home-en.png) |

| Children / 園児マスタ | Child detail / 園児詳細 |
| --- | --- |
| ![Children ja](docs/images/children-ja.png) | ![Child ja](docs/images/child-ja.png) |

| Classes / クラスマスタ | Class detail / クラス詳細 |
| --- | --- |
| ![Classes ja](docs/images/classes-ja.png) | ![Class ja](docs/images/class-ja.png) |

| Attendance / 登降園履歴 | Attendance detail / 登降園記録 |
| --- | --- |
| ![Attendance ja](docs/images/attendance-ja.png) | ![Attendance detail ja](docs/images/attendance-detail-ja.png) |

| Pickup defaults / お迎え情報 | Pickup defaults (en) |
| --- | --- |
| ![Pickup ja](docs/images/pickup-ja.png) | ![Pickup en](docs/images/pickup-en.png) |

## Features / Funcionalidades

- **Home hub** with the three modules (children & classes, attendance
  records, pickup defaults) and live record counters.
- **Children & Classes** — searchable list (by code/name), class filter,
  CRUD with modal detail dialogs, computed `ageText` from the birthday.
- **Attendance records** — per-date and per-class filtering, child picklist,
  status flags (present / absent / late / early leave), arrival & departure
  times bound directly to ORDA time attributes, health block (condition,
  temperature, breakfast, bowel movement) and planned pickup.
- **Pickup defaults** — usual pickup person (radio group) and default pickup
  time (hour/minute dropdowns), stored verbatim per child.
- **Audit trail** — `createdAt` / `createdBy` / `updatedAt` / `updatedBy`
  stamped by a shared `StampAudit` routine.
- **Bilingual UI (en/ja)** — all strings externalised to XLIFF
  (`Resources/en.lproj`, `Resources/ja.lproj`); the UI language follows the
  4D application language.

## Running / Como executar

1. Open `Project/FMP_SchoolRuns.4DProject` in 4D 20 R2+ (tested on 21.2 LTS).
2. On first launch the data file is created and `GenerateSampleData` seeds
   5 classes, 3 children, 1 settings record and 3 attendance records.
3. The start method (`Start`) opens the Home hub.

From the command line (headless smoke test):

```sh
tool4d --project Project/FMP_SchoolRuns.4DProject \
       --startup-method Start --skip-onstartup \
       --data "$PWD/Data/data.4DD" --create-data
```

## Schema mapping (FileMaker → 4D) / Mapeamento do esquema

Original tables: `園児マスタ`, `登退園履歴管理`, `クラスマスタ`, `Setting`,
plus the FileMaker plumbing tables (`グローバル`, `■■■マスタ■■■■`,
`■■トランザクション■■`).

| FileMaker | 4D | Notes |
| --- | --- | --- |
| `クラスマスタ` | `Classes` | `クラスID`→`classCode`, `クラス名`→`className` |
| `園児マスタ` | `Children` | see below |
| `登退園履歴管理` | `AttendanceRecords` | see below |
| `Setting` | `Settings` | `園名`→`nurseryName`; `メニュー画像_登園` kept as `menuImageArrival` (empty picture field) |
| `グローバル`, `■■■…` tables | — | dropped: FileMaker global scratch fields / template tables become form variables in 4D |

**Children (`園児マスタ` → `Children`)**

| FileMaker | 4D |
| --- | --- |
| `園児ID` | `childCode` |
| `氏名_園児` | `childName` |
| `生年月日_園児` | `childBirthday` |
| `年齢_園児` | *computed attribute* `ageText` (derived from `childBirthday`) |
| `FK_クラス` (textual) | `classID` — proper N:1 relation to `Classes` |
| `氏名_保護者1` / `生年月日_保護者1` / `連絡先_保護者1` / `…_mail` | `guardian1Name` / `guardian1Birthday` / `guardian1Phone` / `guardian1Mail` |
| `氏名_園児母` / `生年月日_保護者2` / `連絡先_保護者2` / `…_mail` | `guardian2Name` / `guardian2Birthday` / `guardian2Phone` / `guardian2Mail` |
| `年齢_保護者1` / `年齢_保護者2` | — (dropped: not used by the UI) |
| `お迎え_人` / `お迎え_時間` | `pickupPerson` / `pickupTime` |
| `入園日` / `性別` / `備考` | `enrollmentDate` / `gender` / `notes` |
| `クラス名` (denormalised) | removed — read through the relation instead |
| `gスライド` | dropped (FileMaker slide control global) |

**AttendanceRecords (`登退園履歴管理` → `AttendanceRecords`)**

| FileMaker | 4D |
| --- | --- |
| `FK_園児` | `childID` — N:1 relation to `Children` |
| `FK_クラス` | dropped — reachable through `childID` |
| `出欠_出` / `出欠_欠` / `出欠_遅` / `出欠_早` | `flagPresent` / `flagAbsent` / `flagLate` / `flagEarlyLeave` |
| `登園日` | `attendanceDate` |
| `登園時間` / `退園時間` | `arrivalTime` / `departureTime` (4D Time = seconds since midnight) |
| `体調` / `体温` / `体調_内容_c` | `condition` (good/normal/poor key) / `temperature` / `conditionNote` |
| `朝食` / `排便` | `breakfast` / `bowelMovement` (yes/no keys) |
| `お迎え_人_予定` / `お迎え_時間_予定` | `pickupPersonPlanned` / `pickupTimePlanned` |
| `登録日` / `登録日時` / `更新日` / `更新日時` | `createdAt` / `updatedAt` (+ `createdBy` / `updatedBy` via `StampAudit`) |
| `g体温` / `g時間` / `g時間_送迎` / `g送迎者` / `gスライド` | dropped (FileMaker globals → form variables) |

> The original `登退園履歴管理` table shipped **empty**; the demo seed adds
> three attendance records so the list box and the status/arrival columns
> have content out of the box.

## Project layout / Estrutura

```
Project/
  FMP_SchoolRuns.4DProject     # compatibilityVersion 2102, tokenizedText false
  Sources/
    catalog.4DCatalog          # 4 tables, validated against the 4dcatalog DTD
    DatabaseMethods/onStartup.4dm
    Methods/                   # Start, Load*, Open*Detail, StampAudit, ...
    Classes/                   # ChildrenEntity, AttendanceRecordsEntity
    Forms/                     # Home, ChildrenList, ChildDetail, ClassesList,
                               # ClassDetail, AttendanceList, AttendanceDetail,
                               # PickupDefaults
Resources/
  en.lproj, ja.lproj           # XLIFF: messages, fields, buttons, sections
tools/
  localisation/                # strings.json + xliff_pair.py + xliff_check.py
docs/
  images/                      # runtime captures (ja/en)
fm/                            # original FileMaker source (.fmp12)
```

## Credits

- Original FileMaker sample: Claris Japan ([0136](https://content.claris.com/japps/0136)).
- Built with the [4D skills](https://github.com/miyako/skills) agent skillset
  (4dfmp12, 4dcatalog, 4dform, 4dorda, 4dlsp, 4dlocalise, 4dcli, …).
