#!/bin/sh
# Install the Colloid Mix overlay over Colloid-Dark and Colloid-Light.
set -eu

icons_dir="${XDG_DATA_HOME:-$HOME/.local/share}/icons"
root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

for variant in dark light; do
    if [ "$variant" = light ]; then
        theme="Colloid-Light"
    else
        theme="Colloid-Dark"
    fi
    target_root="$icons_dir/$theme"
    if [ ! -d "$target_root" ]; then
        echo "Missing $target_root; install Colloid first." >&2
        exit 1
    fi
    find "$root/$variant" -type f -name '*.svg' | while IFS= read -r src; do
        rel=${src#"$root/$variant/"}
        target="$target_root/$rel"
        [ -d "$(dirname -- "$target")" ] || continue
        cp "$src" "$target"
        chmod 644 "$target"
    done
    if command -v gtk-update-icon-cache >/dev/null 2>&1; then
        gtk-update-icon-cache -q -f -t "$target_root" 2>/dev/null || true
    fi
done

echo "Installed Colloid Mix into Colloid-Dark and Colloid-Light."
