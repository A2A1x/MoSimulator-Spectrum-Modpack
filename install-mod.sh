#!/bin/bash
# Installs a SpectrumMod (GammaRay) release zip into MoSim V26's Mods folder on macOS or Linux, replacing any older version.
# Windows: use install-mod.bat instead.
# Usage, in Terminal:
#   bash ~/Downloads/install-mod.sh               # uses the newest SpectrumMod zip for this OS in Downloads
#   bash ~/Downloads/install-mod.sh path/to.zip   # or a specific zip
set -e

case "$(uname -s)" in
    Darwin)
        os=MacOS
        # The macOS build's data folder is named after its bundle identifier, not CascadeStudios/MoSim
        mods="$HOME/Library/Application Support/com.mosimulator.mosimulator/Mods" ;;
    Linux)
        os=Linux
        mods="${XDG_CONFIG_HOME:-$HOME/.config}/unity3d/CascadeStudios/MoSim/Mods" ;;
    *)
        echo "Unsupported OS $(uname -s). On Windows, run install-mod.bat."
        exit 1 ;;
esac

zip="${1:-$(ls -t "$HOME"/Downloads/SpectrumMod*"$os"*.zip 2>/dev/null | head -1)}"
if [ ! -f "$zip" ]; then
    echo "Couldn't find a SpectrumMod $os zip in Downloads. Pass its path: bash install-mod.sh /path/to/zip"
    exit 1
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

# The zip is made on Windows with backslash paths; unzip converts them and exits 1 (warning) when it does
unzip -q "$zip" -d "$tmp" || [ $? -eq 1 ]
if ! ls "$tmp"/reefscape_spectrummod/*/modpack.json >/dev/null 2>&1; then
    echo "$zip isn't a MoSim V26 SpectrumMod build (no reefscape_spectrummod/.../modpack.json inside). 2025 builds are for MoSimulator v25."
    exit 1
fi

mkdir -p "$mods"
rm -rf "$mods/reefscape_spectrummod"
mv "$tmp/reefscape_spectrummod" "$mods/"
echo "Installed $(basename "$zip") to $mods/reefscape_spectrummod"
echo "Restart MoSim if it's open, then pick the SpectrumMod modpack in robot setup."
