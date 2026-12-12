#!/bin/bash
# GNOME desktop preferences for Ubuntu 26.04. Per-user gsettings, so no sudo;
# run as the desktop user, not root. Safe to re-run.

set -e

echo "=== Dock at the bottom of the screen ==="
gsettings set org.gnome.shell.extensions.dash-to-dock dock-position 'BOTTOM'

echo "=== No password lock after the screen blanks ==="
# The screen still blanks on idle; it just does not lock. Locking on suspend
# (lid close) is a separate key and is left on, since this machine travels.
gsettings set org.gnome.desktop.screensaver lock-enabled false

echo "=== GNOME tweaks done ==="
