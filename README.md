# Drop Condition Overhaul

A mod for **S.T.A.L.K.E.R. Anomaly G.A.M.M.A.** by Expand.

**[Download the latest version](https://github.com/expand0501/drop-condition-overhaul/releases/latest)** · [Русский](#русский)

Replaces the flat min/max condition roll of dph's "Configurable loot condition" with a curve you shape in MCM.
Guns, and armor + helmets, are set separately for each NPC rank plus Zombied, with a live graph of the result.

## Features

- Four sliders per rank: minimum %, maximum %, peak position and peak sharpness (0 = flat like the old mod).
- Presets: dph defaults, Peaked dph ranges, Bell around the middle, Mostly worn, Mostly good, plus a custom slot.
  You can save your own values into any slot.
- "Autofill" fills the ranks between Novice and Legend from those two.
- MCM ammo settings affect loose firearm rounds generated at death and on first search.
- Outfits and helmets you put into a corpse keep their condition. Optional debug logs and PDA messages report gear pickups.
- "Always spawn" tab: a gun on the corpse if none is left, always-dropped armor, a guessed outfit for unknown NPC
  models and at least one part on mutant corpses.

## Installation (Mod Organizer 2)

1. Install the zip from [Releases](https://github.com/expand0501/drop-condition-overhaul/releases) as a new mod.
2. **Disable** "152- Configurable loot condition - dph". This mod keeps dph's settings paths working by itself.
3. Keep "G.A.M.M.A. Economy" enabled.
4. In game: MCM > Drop Condition Overhaul (tabs Armor, Guns, Ammo, Debug, Always spawn).

The full manual is in [`src/README.txt`](src/README.txt) (also inside the zip).
Changes per version: [`CHANGELOG.md`](CHANGELOG.md).

## Bug reports

Open an [issue](https://github.com/expand0501/drop-condition-overhaul/issues) with the lines containing `lcc` or
`[DCO]` from `Anomaly\appdata\logs\xray_*.log` and describe what you saw.

## License

[CC BY-NC-SA 4.0](LICENSE): you may share and change this mod, including in modpacks, if you credit Expand,
do not use it commercially and keep the same license.

---

## Русский

Мод для **S.T.A.L.K.E.R. Anomaly G.A.M.M.A.**, автор Expand.

**[Скачать последнюю версию](https://github.com/expand0501/drop-condition-overhaul/releases/latest)**

Заменяет равномерный бросок состояния (минимум/максимум) из мода dph "Configurable loot condition" кривой, которую
вы настраиваете в MCM. Оружие и броня со шлемами настраиваются отдельно для каждого ранга NPC и для зомбированных,
результат сразу виден на графике.

### Возможности

- Четыре ползунка на ранг: минимум %, максимум %, положение пика и острота пика (0 = ровно, как в старом моде).
- Пресеты: значения dph, диапазоны dph с пиком, «колокол» посередине, в основном изношенное, в основном хорошее, а также
  свой слот. Свои значения можно сохранить в любой слот.
- «Автозаполнение» заполняет ранги между Новичком и Легендой по их значениям.
- Настройки MCM действуют на патроны россыпью, которые появляются при смерти NPC и при первом обыске.
- Броня и шлемы, которые вы кладёте в труп, сохраняют состояние. Подбор снаряжения можно отслеживать в отладочном логе и в КПК.
- Вкладка «Гарантированный лут»: оружие на трупе, если другого не осталось, гарантированная броня, подбор брони для
  неизвестных моделей NPC и хотя бы одна часть на трупах мутантов.

### Установка (Mod Organizer 2)

1. Установите zip из [Releases](https://github.com/expand0501/drop-condition-overhaul/releases) как новый мод.
2. **Отключите** "152- Configurable loot condition - dph". Этот мод сам поддерживает его пути настроек.
3. "G.A.M.M.A. Economy" оставьте включённым.
4. В игре: MCM > Drop Condition Overhaul (вкладки Armor, Guns, Ammo, Debug, Always spawn).

Полное описание (на английском) — в [`src/README.txt`](src/README.txt), он же лежит в архиве.

### Сообщить об ошибке

Создайте [issue](https://github.com/expand0501/drop-condition-overhaul/issues) и приложите строки с `lcc` или
`[DCO]` из `Anomaly\appdata\logs\xray_*.log`, опишите, что произошло.

### Лицензия

[CC BY-NC-SA 4.0](LICENSE): мод можно распространять и изменять, в том числе включать в сборки, если указать
автора (Expand), не использовать его в коммерческих целях и сохранить ту же лицензию.
