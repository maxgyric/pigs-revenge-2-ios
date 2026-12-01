# Pigs Revenge 2: iOS port

An unofficial port of the Android game *Pigs Revenge 2* (AA games, 2016, GameMaker Studio 1.4) to iOS, built entirely in GitHub Actions.

## Pipeline

The game data currently is **Gurt Revenge** (a private mod with real photos of friends). The repository is
public, so the data and everything derived from it stay encrypted with the secret `GURT_DATA_KEY`.

1. **`data/game.droid.enc`**: the game data (AES-256, `openssl enc -aes-256-cbc -pbkdf2 -iter 200000`).
   `data/` also has the original music, icon and splash.
2. **Decompile** (`.github/workflows/decompile.yml`): builds UndertaleModTool, exports code, sprites, sounds and
   metadata (`tools/ExportMeta.csx`) and pushes them **encrypted** to the branch `export-enc`.
3. **Build** (`.github/workflows/build-ios.yml`, macOS): decrypts the export, generates the GameMaker project with
   `tools/convert.py` (never committed), builds it with Igor and `xcodebuild`, and publishes the unsigned `.ipa`
   inside a password-protected 7z on the release `gurt-latest`.

`tools/convert.py` translates GMS 1.4 code: numeric sprite/sound indices (`__S`, `__SR`, `__A`), views to cameras
(incl. `view_object` → camera target), `#` newlines, logical screen size for phones. Every event and script runs
inside try/catch: a GML error is shown at the bottom left of the screen instead of closing the game.
Local run: `python3 tools/convert.py <export dir> data project`.

Needs the secrets `GURT_DATA_KEY` and `LICENCE_PLIST` (or `ACCESS_KEY`).

## Installing

Download `GurtRevenge-ios.7z` from the **gurt-latest** release, unpack it with 7-Zip (password = `GURT_DATA_KEY`) and install `GurtRevenge.ipa` with [Sideloadly](https://sideloadly.io) using your Apple ID. With a free Apple ID the app must be re-installed every 7 days.
