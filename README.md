# Colloid Mix

An opinionated overlay for [Colloid](https://github.com/vinceliuice/Colloid-icon-theme) on GNOME.
It keeps Colloid as the base theme and replaces selected symbolic and app icons so the
Shell, Nautilus, and flatpak/libadwaita apps share one visual language.

![Custom icon highlights](docs/preview.png)

## Design logic

- **Colloid is the base.** Its palette, corners, and filled app/device icons stay untouched.
- **One thin line weight at 16 px.** Shell status icons, action symbols, and places use
  canonical thin symbolic linework (Yaru/Adwaita/Reversal) over Colloid. Symbols are
  cropped to a 16 x 16 box with a tight ~0.05 margin instead of inheriting 22/24 px padding.
- **Colloid geometry for Shell chrome.** Top-bar Wi-Fi, audio, Bluetooth, night light,
  airplane mode, and power icons are redrawn from Colloid's 22/24 px shapes into crisp
  16 px viewBoxes so they match Quick Settings.
- **Hand-redrawn details keep the same stroke.** The Projects folder keeps the original
  pen-and-set-square drafting motif, pixel-hinted at 1 px. The screenshot icon combines
  Tela's three-corner frame arrangement with Colloid's 1 px outline camera. Settings uses
  Colloid's thin cog for both the app icon and the control-center button. Caffeine uses
  Colloid's full/empty cups.
- **Dark and light stay in sync.** Every override exists twice: `dark/` for Colloid-Dark
  and `light/` for Colloid-Light. Symbolic fills are `#dedede` / `#363636`.

## Install

Requires Colloid-Dark and Colloid-Light to be installed in
`${XDG_DATA_HOME:-$HOME/.local/share}/icons`.

```sh
./install.sh
```

The script copies the overlay files over the installed Colloid themes and refreshes their
icon caches. Re-run it after updating the repo. To undo, reinstall Colloid.

## Layout

```text
dark/    overlay for Colloid-Dark (actions, apps, categories, devices, emblems, mimetypes, places, status)
light/   overlay for Colloid-Light
```

## Credits and licenses

See [CREDITS.md](CREDITS.md). Project code and original SVGs are GPL-3.0-or-later;
imported icons remain under their upstream licenses.
