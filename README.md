# Minor Inventions Homebrew tap

## Morse

On an Apple Silicon Mac with macOS 15 or later, choose one channel.

**Stable** installs the latest stable release.

```sh
brew install --cask minor-inventions/tap/morse
```

**Beta** installs the build currently offered to beta testers. Pick **Beta** in
**Settings → Updates** to keep getting beta updates in Morse.

```sh
brew install --cask minor-inventions/tap/morse@beta
```

If Homebrew asks for trust, review the cask and follow its instructions for
that cask. Both channels install `/Applications/Morse.app`. To switch casks,
quit Morse and uninstall the existing cask first, for example
`brew uninstall --cask minor-inventions/tap/morse` when moving from stable to beta.
Avoid `--zap` to keep your settings. Switching to the stable cask may install an
older version. To wait for stable to catch up instead, select **Stable** in Morse.

## Keeping the downloads current

**Update Morse casks** runs daily and accepts a manual or automated dispatch
on main. Each run checks both channels independently. Stable follows the
[latest release](https://github.com/minor-inventions/morse-releases/releases/latest).
Beta follows the [published beta feed](https://github.com/minor-inventions/morse-releases/blob/main/beta/appcast.xml).
Each cask pins the release URL and SHA-256 for the signed DMG. A downgrade,
unexpected asset, or changed digest for an existing version stops that channel.

Run the offline tests with Python 3.9 or newer. Live checks also need an
authenticated GitHub CLI. They exit unsuccessfully if a pin is stale.

```sh
python3 -B -m unittest discover -s scripts
python3 scripts/update.py --check stable
python3 scripts/update.py --check beta
```

Omit `--check` to update a local pin. To retry a failed sync, run **Update
Morse casks** from Actions on main.
