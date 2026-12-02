#!/usr/bin/env bash
set -euo pipefail

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

clone() {
	local url="$1" dest="$2"
	if [ -d "$dest/.git" ]; then
		echo "skip   $dest (already cloned)"
		return
	fi
	echo "clone  $url -> $dest"
	git clone --depth 1 "$url" "$dest"
}

# alacritty themes
clone https://github.com/alacritty/alacritty-theme "$CONFIG_DIR/alacritty/themes"

# tmux plugins: TPM itself, then the plugins listed in tmux.conf
clone https://github.com/tmux-plugins/tpm "$CONFIG_DIR/tmux/plugins/tpm"
clone https://github.com/tmux-plugins/tmux-resurrect "$CONFIG_DIR/tmux/plugins/tmux-resurrect"
clone https://github.com/tmux-plugins/tmux-continuum "$CONFIG_DIR/tmux/plugins/tmux-continuum"

echo "done"
