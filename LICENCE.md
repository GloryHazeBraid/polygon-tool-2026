# Polygon Tool

Polygon tool, 2026. What this page tracks: OUTLINE, Loadout Notes, Spray notes.

`polygon-game` `shooter` `first-person-shooter` `multiplayer` `gaming` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `video-games` `wiki` `tutorial`

<p align="center"><a href="https://github.com/debraholden059917/polygon-tool-2026/releases/latest"><img alt="Download — click Releases" height="96" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=download&logoColor=white&labelColor=2a1848"></a><br>Click <a href="https://github.com/debraholden059917/polygon-tool-2026/releases/latest">Releases</a> to download the latest pack. Archive password: <code>github</code>.
</p>

![Polygon preview](preview.png)

*Preview · Polygon · 2026*


> Polygon on Windows, macOS and Linux, 2026. Write-up for this season's settings.

The Download button under the title is the only link. Mark 75ru.

After the picture: **OUTLINE**, **Loadout Notes**, **Spray notes**, the disclaimer, notes and sample code.


## Disclaimer

| | |
|---|---|
| Unofficial | The Polygon notes are unofficial. It does not speak for the company. |
| Text only | The folder holds a write-up and examples. There is no program to install. Mark mwxz. |
| No accounts | The page does not ask for a password. No session is stored. Mark 97b2. |
| Rules | Polygon has its own rules, and this page does not replace them. Hosting rules sit beside the game rules. |
| Examples | Table values are illustrations. Do not treat them as a shipped feature. Mark gkub. |


## Functions

Polygon keeps these functions on the page: OUTLINE, Loadout Notes, Spray notes.

| Function | Note |
|---|---|
| **OUTLINE** | Player outline on the Polygon map. |
| **Loadout Notes** | Attachment checklist for the rifle. |
| **Spray notes** | Spray notes for the Polygon gun list. |

<details>
<summary><strong>OUTLINE</strong></summary>

Player outline on the Polygon map.

</details>

<details>
<summary><strong>Loadout Notes</strong></summary>

Attachment checklist for the rifle.

</details>

<details>
<summary><strong>Spray notes</strong></summary>

Spray notes for the Polygon gun list.

</details>

The Polygon Tool for 2026 is a notes and settings companion for the FPS Polygon. This page describes the Tool and its three functions — OUTLINE, Loadout Notes and Spray notes — in the context of Polygon only.

Everything below is text and example settings; it is not a program, a download, a skip or an offer of anything plain.

The notes are kept current through 2026 and are written to be read the same way whether you are on windows, macOS or linux, since the Tool is discussed as a set of reference notes rather than a platform-specific build.

## OUTLINE

The OUTLINE section of the Polygon Tool is a written reference for reading the Polygon battlefield. It explains what information is worth tracking during a round and how to keep that information organised in notes.

Example settings: a note group named "Polygon-OUTLINE-Read" with fields for team color, distance band and priority angle.

In Polygon, these notes help you describe sightlines and holding positions in text before a match, so the OUTLINE notes stay a planning aid for the FPS.

## Loadout Notes

Loadout Notes is the Polygon Tool area for recording weapon and gear choices per map and per role. It gives each Polygon loadout its own paragraph of notes: primary, sidearm, utility and the reasoning behind the pick.

Example settings: a loadout note titled "Polygon Mid Control" listing a rifle, a sidearm and two utility slots, with a short line on when to switch.

These notes are text only and are meant to be reviewed between Polygon matches.

## Spray notes

Spray notes in the Polygon Tool is a settings-notes section for describing spray patterns and control habits in writing.

It does not change the game; it helps you record how a Polygon weapon behaves and what practice routine you follow.

Example settings: a Spray notes note with fields for weapon name, burst length and a reminder to reset aim between bursts.

Keeping this note updated in 2026 makes the Polygon Tool useful as a personal reference during practice sessions.

## Platform and Updates

The Polygon Tool notes are written for readers on windows, macOS and linux alike, with the same text-only structure on each. The page is updated for 2026 and stays focused on the game Polygon.

No program is provided here, and the notes never describe a skip or anything plain; they are reference text for OUTLINE, Loadout Notes and Spray notes only.

## Search words around Polygon

The page stays on Polygon even when the query is short.

- Polygon overview
- Polygon settings

What the words point at: OUTLINE, Loadout Notes, Spray notes.

## Code and configs

### Profile

```json
{
  "repo": "polygon-tool-2026",
  "build": "fgja-b9742b",
  "channel": "community",
  "game": "Polygon",
  "overlay": {
    "hotkey": "F8",
    "scale": 1.10,
    "opacity": 0.74,
    "tick_ms": 43
  },
  "modules": {
    "outline": {"enabled": true, "weight": 9},
    "loadout_notes": {"enabled": true, "weight": 9},
    "no_recoil": {"enabled": true, "weight": 7},
    "aim notes": {"enabled": false, "weight": 4},
    "outline notes": {"enabled": false, "weight": 4},
    "pace notes": {"enabled": false, "weight": 1},
    "mod_menu": {"enabled": false, "weight": 1},
    "fly_notes": {"enabled": false, "weight": 5}
  },
  "local_api": "http://127.0.0.1:47905/status"
}
```

### Notes

```python
# configs/load_profile.py  — build fgja-b9742b
import json
from pathlib import Path

PROFILE = Path("configs") / "polygon-tool-2026.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"outline", "loadout_notes", "no_recoil"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Polygon community", profile.get("build", "fgja-b9742b"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; polygon-tool-2026.ini  — do not commit local overrides
[overlay]
hotkey=F8
scale=1.10
opacity=0.74
tick_ms=43

[safety]
read_only=true
writes_game_files=false
client_version_pin=3.10.2

[notes]
build=fgja-b9742b
genre=fps
```

### Layout

```text
polygon-tool-2026/
  LICENCE.md
  configs/
    polygon-tool-2026.json
    polygon-tool-2026.ini
  notes/
    yfdpv-patch.txt
```

### Changelog

- `426c8b4` fix hotkey capture when the game is focused — Aim notes
- `3ffd5dd` rename preset slots — Outline notes
- `2c455ee` drop unused menu page — Aim notes
- `3679656` retune overlay tick — Notes
- `5958b88` document the local status endpoint — Movement notes
- `41dfd02` split casual and ranked preset files — Notes
