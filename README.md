# Colloid Mix

An icon overlay for [Colloid](https://github.com/vinceliuice/Colloid-icon-theme) on GNOME.
Colloid-Dark and Colloid-Light remain installed as the base themes.
This repository contains only the SVG files that the overlay replaces or adds.

![Sample of the mix and custom icons](docs/sample.png)

## Contents

- **Yaru symbolic overrides.** Thin 16 px linework from Yaru for actions, apps, categories,
  devices, emblems, mimetypes, places, settings categories, and status icons. These icons
  set the line weight for GNOME Shell, Nautilus, and libadwaita apps.
- **Adwaita weather symbols.** Thirteen symbolic weather status icons (clear, cloud, fog,
  overcast, alert, showers, snow, storm, tornado, windy) from Adwaita, as 1 px rounded
  strokes on 16 x 16 viewBoxes.
- **Extended weather symbols.** WhiteSur symbols for weather status names outside
  Adwaita's symbolic set.
- **Colloid-derived status icons.** Top-bar status icons such as Wi-Fi, audio, Bluetooth,
  night light, airplane mode, and shutdown. The shapes come from Colloid at 22/24 px and
  use 16 x 16 viewBoxes for the GNOME Shell panel.
- **Adwaita VPN status icon.** Adwaita's shield-and-key `network-vpn` symbol as 1 px
  filled outline paths on a 16 x 16 viewBox. The other VPN states come from Colloid.
- **Custom Projects folder icon.** A pen-and-set-square emblem on the Colloid folder shell.
  The emblem uses the same tint as the stock Colloid folder badges. The set-square diagonal
  is smoothed for the scalable size. The symbolic folder-projects icon uses the original
  pixel-hinted glyph.
- **Custom Screenshot icon.** A three-corner frame layout with a Colloid-line camera. The
  overlay maps it to the screenshot action names and app icon names.
- **Custom power mode icons.** Thin 1 px adaptations of the Adwaita power-saver leaf,
  balanced scale, and performance speedometer motifs for the power-profile status names,
  including RTL and xsi aliases.

Files absent from `dark/` and `light/` come from the installed Colloid theme.

## Design notes

- Symbolic glyphs use a 16 x 16 grid with tight crops. They do not use the 22/24 px padding
  of the upstream files.
- Each override has two variants. `dark/` targets Colloid-Dark and uses `#dedede` symbolic
  fills. `light/` targets Colloid-Light and uses `#363636` symbolic fills.
- Colloid-derived icons keep the Colloid shapes. The custom Projects and Screenshot icons
  use the same thin stroke weight and geometry as the rest of the mix.
- Weather symbols use 1 px strokes with rounded caps and joins on a 16 x 16 grid.

## Install

The install command requires Colloid-Dark and Colloid-Light in
`${XDG_DATA_HOME:-$HOME/.local/share}/icons`.

1. Open a terminal in the repository root.
2. Run `./colloid-mix install`.

The install command copies the overlay files over the installed Colloid themes and
refreshes the icon caches. It also links the `colloid-mix` command into `~/.local/bin`.
Use `--bin-dir DIR` together with
`install` to use another directory. Use `--no-path` to skip the command link. Run the
command again after updating the repository. To remove the overlay, reinstall Colloid.

## Layout

```text
dark/    overlay for Colloid-Dark (actions, apps, categories, devices, emblems, mimetypes, places, status)
light/   overlay for Colloid-Light
```

## Credits and licenses

See [CREDITS.md](CREDITS.md). The project code and original SVG files use
GPL-3.0-or-later. Imported icons keep their upstream licenses.
