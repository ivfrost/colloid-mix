# Colloid Mix

An overlay for [Colloid](https://github.com/vinceliuice/Colloid-icon-theme) on GNOME.
Colloid stays installed as the base theme; this repo contains only the files that the mix
changes or adds on top of it.

![Sample of the mix and custom icons](docs/sample.png)

## What changes over Colloid

- **Yaru symbolic overrides.** Most of the overlay is thin 16 px linework from Yaru,
  layered over Colloid for places, actions, status, settings categories, and app symbols
  (including the refreshed weather symbols). This gives the Shell, Nautilus, and apps one
  consistent line weight.
- **Colloid-derived Shell adjustments.** Top-bar Wi-Fi, audio, Bluetooth, night light,
  airplane mode, shutdown, and related status icons are Colloid's 22/24 px shapes
  normalised into crisp 16 px viewBoxes so the panel matches Quick Settings. The scalable
  Settings icon reuses Colloid's thin symbolic cog instead of Colloid's embedded-PNG app
  icon.
- **Stock Colloid substitutions.** A few existing Colloid icons are remapped rather than
  newly designed: the generic Colloid folder replaces Colloid's badged Projects folder and
  supplies its open states, and Colloid's thin symbolic cog is used as the scalable
  Settings app icon in place of Colloid's embedded-PNG gear.
- **Custom originals.**
  - Projects sidebar glyph: hand-redrawn, pixel-hinted 1 px pen-and-set-square drafting
    motif.
  - Screenshot icon: custom SVG with a three-corner frame arrangement and a
    Colloid-line camera, mapped to the screenshot action and app icon names.

Stock Colloid files that already exist in the base theme are not bundled in this overlay
(for example the Caffeine cups and the Settings symbolic cog symlinks).

## Design notes

- **16 px first.** Symbolic glyphs are kept on a 16 x 16 grid with tight crops instead of
  inheriting 22/24 px padding; the Shell's 16 px panel then renders the same weight as the
  rest of the mix.
- **Dark and light stay in sync.** Every override exists twice: `dark/` for Colloid-Dark
  and `light/` for Colloid-Light. Symbolic fills are `#dedede` / `#363636`.
- **Match the base, then diverge deliberately.** Colloid-shaped elements stay in Colloid's
  visual language; the custom Projects and Screenshot icons keep the same thin stroke
  weight while using their own drafting and framing geometry.

## Install

Requires Colloid-Dark and Colloid-Light in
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

See [CREDITS.md](CREDITS.md). Project code and original SVG additions are
GPL-3.0-or-later; imported icons remain under their upstream licenses.
