#!/bin/bash

# Terminal setup for Claude Code work, Ubuntu 22.04, 24.04 and 26.04.
# Run with sudo, then run dotfiles/stow.sh as your user.

apt -y update

apt install -y \
    fzf \
    stow \
    tmux \
    wl-clipboard \
    xclip

# Ghostty terminal (snap by Ken VanDine; classic confinement)
snap install ghostty --classic

# Ghostty as x-terminal-emulator, for apps that launch "a terminal". GNOME's Ctrl+Alt+T goes through xdg-terminal-exec instead; the xdg-terminals stow package covers that.
update-alternatives --install /usr/bin/x-terminal-emulator x-terminal-emulator /snap/bin/ghostty 60
update-alternatives --set x-terminal-emulator /snap/bin/ghostty
