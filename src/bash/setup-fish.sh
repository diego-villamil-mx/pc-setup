#!/usr/bin/env bash
# Set up fish on Fedora. Link config.fish and fish_plugins first.


set -euo pipefail
here=$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")
repo=$(realpath "$here"/../..)

# 1. Packages: fd-find and bat are for fzf.fish
sudo dnf install -y fish fzf fd-find bat direnv

# 2. Meslo font, for Tide's icons
fonts="$HOME/.local/share/fonts"
url="https://github.com/romkatv/powerlevel10k-media/raw/master"
mkdir -p "$fonts"
for style in "Regular" "Bold" "Italic" "Bold Italic"; do
    file="MesloLGS NF $style.ttf"
    curl -fL -o "$fonts/$file" "$url/${file// /%20}"
done
fc-cache -f

# 3. Everything listed in fish_plugins
fish -c 'curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source; and fisher update'

# 4. My Tide settings, if saved
tide="$repo/my-pc/home/.config/fish/tide-settings.fish"
if [ -f "$tide" ]; then
    fish -c "source '$tide'"
fi