# Pigs Revenge 2: iOS port

An unofficial port of the Android game *Pigs Revenge 2* (AA games, 2016, GameMaker Studio 1.4) to iOS, built entirely in GitHub Actions.

## Pipeline

The game data currently is **Gurt Revenge** (a friend's mod of the game, gurt-39).

1. **`data/game.droid`**: the game data. `data/` also has the original music, icon and splash.
2. **Decompile** (`.github/workflows/decompile.yml`): builds UndertaleModTool and exports code, sprites, sounds and
   metadata (`tools/ExportMeta.csx`) to the branch `export` (`export.tar.gz`).
3. **Build** (`.github/workflows/build-ios.yml`, macOS): generates the GameMaker project from the export with
   `tools/convert.py` (not committed), builds it with Igor and `xcodebuild`, and publishes the unsigned `.ipa`
   on the release `gurt-latest`.

`tools/convert.py` translates GMS 1.4 code: numeric sprite/sound indices (`__S`, `__SR`, `__A`), views to cameras
(incl. `view_object` → camera target), `#` newlines, logical screen size for phones. Every event and script runs
inside try/catch: a GML error is shown at the bottom left of the screen instead of closing the game.
Local run: `python3 tools/convert.py <export dir> data project`.

Needs the secret `LICENCE_PLIST` (or `ACCESS_KEY`).

## Installing

Download `GurtRevenge.ipa` from the **gurt-latest** release and install it with [Sideloadly](https://sideloadly.io) using your Apple ID. With a free Apple ID the app must be re-installed every 7 days.
