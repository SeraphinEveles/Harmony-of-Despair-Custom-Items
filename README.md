# Harmony of Despair custom weapons

Custom weapons for **Castlevania: Harmony of Despair** (PS3, played in RPCS3): 33 new weapons for Charlotte, Jonathan, Julius,
Richter, Simon and Yoko. They are made for the "Custom Weapons" option of the Harmony of Despair Archipelago world.

- Elemental whips for Jonathan, Julius and Richter, with matching whips for Simon
- Elemental tomes for Charlotte, including the Tome of Cerberus
- Elemental staves for Yoko
- All of them are two-handed, so they work in the weapon menu without extra copies of the Vampire Killer
- The Archipelago logo for chest popups (the icon sheets)

## This repository contains no game files

Everything here is a **patch**: a small file that only describes the difference between the original game file and the
modified one. Your own PC applies the patches to your own copy of the game. The patches only work on the original,
unmodified game files, so you need the game in RPCS3 with the Fuma DLC installed. This project is a fan mod and is not
made by, affiliated with or endorsed by Konami.

## What you need

- Castlevania: Harmony of Despair in RPCS3 (title ID NPUB30505), with the **Fuma DLC** installed (the weapons live in its data
  folder). Julius, Richter, Yoko and Simon also need their own DLC to use their weapons; the installer skips what it cannot find.
- [Floating IPS (Flips)](https://github.com/Alcaro/Flips), a free patch tool. Download `flips.exe` from its Releases page and
  put it next to `install.bat`.

## Install

1. Close RPCS3.
2. Put `flips.exe` in the same folder as `install.bat`.
3. Run `install.bat`. It asks for your RPCS3 folder (the one that contains `dev_hdd0`). You can also give the folder up front:
   `install.bat "E:\Games\RPCS3"`.

Every file it replaces is first kept next to it as `<name>.hodcw.bak`. If something fails, `patch_log.txt` says which file. A file
is refused if it is not the original game file, for example if something else already modified it.

## Uninstall

Run `uninstall.bat`; it asks for the same folder (or give it up front: `uninstall.bat "E:\Games\RPCS3"`). It puts the `.hodcw.bak` files back and removes the weapon graphics
that were added.

## By hand

Open `flips.exe`, choose *Apply Patch*, pick a `.bps` file from `patches/`, then the original game file it belongs to (same path
under `USRDIR`; for the weapon graphics, the matching file is named on that file's line in `install.bat`), and save the result
in its place.

## The weapons

| Item | Weapon | Who can use it |
|---:|---|---|
| 146 | Tome of Cerberus | Charlotte |
| 147 | Flame Whip | Jonathan, Julius, Richter |
| 148 | Frost Whip | Jonathan, Julius, Richter |
| 149 | Storm Whip | Jonathan, Julius, Richter |
| 150 | Undead Killer | Jonathan, Julius, Richter |
| 151 | Hex Whip | Jonathan, Julius, Richter |
| 152 | Venom Whip | Jonathan, Julius, Richter |
| 153 | Stone Whip | Jonathan, Julius, Richter |
| 154 | Razor Whip | Jonathan, Julius, Richter |
| 155 | Tome of Phlegethon | Charlotte |
| 156 | Tome of Cocytus | Charlotte |
| 157 | Tome of Raijin | Charlotte |
| 158 | Tome of the Seraphim | Charlotte |
| 159 | Tome of Hecate | Charlotte |
| 160 | Tome of the Hydra | Charlotte |
| 161 | Tome of Medusa | Charlotte |
| 162 | Tome of the Reaper | Charlotte |
| 163 | Flame Whip (Simon) | Simon |
| 164 | Frost Whip (Simon) | Simon |
| 165 | Storm Whip (Simon) | Simon |
| 166 | Undead Killer (Simon) | Simon |
| 167 | Hex Whip (Simon) | Simon |
| 168 | Venom Whip (Simon) | Simon |
| 169 | Stone Whip (Simon) | Simon |
| 170 | Razor Whip (Simon) | Simon |
| 171 | Phoenix Staff | Yoko |
| 172 | Glacier Staff | Yoko |
| 173 | Tempest Staff | Yoko |
| 174 | Seraph Staff | Yoko |
| 175 | Hexwood Staff | Yoko |
| 176 | Nightshade Staff | Yoko |
| 177 | Basilisk Staff | Yoko |
| 178 | Umbral Staff | Yoko |

Whips and staves deal strike plus their element, tomes only their element (the Razor Whip adds slash, the Tome of the Reaper is
slash only). Characters who cannot normally swap weapons can show display issues with their second hand.

## Only the Archipelago logo

The `ap-logo-only` folder holds just the three icon-sheet patches (armor, item and sub-weapon) with their own `install.bat` and
`uninstall.bat`, for anyone who wants the logo on chest popups without the weapons or the Fuma DLC. It is used the same way as the
main installer: put `flips.exe` next to its `install.bat`, close RPCS3 and run it. The main installer already includes these
patches, so do not run both.

## What the patches change

| Game file (under `RPCS3/dev_hdd0/game/NPUB30505/USRDIR/`) | Change |
|---|---|
| `dlc/dlc16_player_fuma/data/item/weaponset_dlc16.dat` | The weapon table: 35 records (Fuma's own, an unused slot 145, and the 33 custom weapons) |
| `dlc/dlc16_player_fuma/data/text/textres16_*.txrc` | Names and descriptions, all six languages |
| `dlc/dlc16_player_fuma/data/opd/weapon/wp/` | 194 new weapon graphics, each patched from a base-game weapon file |
| `data/gimmick/icon/icon00_weapon.dds` | The weapon icons (the sheet also holds the Archipelago logo cell) |
| `data/gimmick/icon/icon00_armor.dds`, `icon00_item.dds`, `icon00_sub.dds` | The Archipelago logo cell only, shown on chest popups by the Archipelago world |
| `data/player/player_default.def` and the Julius, Richter, Yoko and Simon `.def` files | One byte each: unlocks the weapon slot |

Nothing else is touched.

## AI disclosure

This project was made with the help of AI. The Claude AI assistant by Anthropic helped build the modified weapon data, graphics
edits, patches, install scripts and this documentation. The work was directed, tested in the game and approved by the project
owner. The patches have not all been tested on every setup, so please report problems as issues.

## Credits

Patching uses [Floating IPS](https://github.com/Alcaro/Flips) by Alcaro. The patches are in the BPS format.

## License

The patches, scripts and documentation in this repository are released under the [MIT License](LICENSE). The license covers
only the work in this repository. It does not cover the game, its data or its assets, and none of those are included: Castlevania
and Castlevania: Harmony of Despair belong to Konami. This is a fan project and is not made by, affiliated with or endorsed by
Konami. Floating IPS is a separate program with its own license (GPL-3.0) and is not included.
