#!/usr/bin/env bash
set -euo pipefail

# GNOME settings that distro upgrades flip back to new defaults.
# Re-run after upgrades; makesymlinks.sh calls this on fresh machines.

echo "Setting up GNOME settings..."

if ! command -v gsettings >/dev/null 2>&1; then
    echo "gsettings not found, skipping"
    exit 0
fi

# Middle-click (primary selection) paste. GNOME 50+ ships it disabled by
# default (gsettings-desktop-schemas !119); Fedora 45 picked that up.
# https://discourse.gnome.org/t/please-retain-middle-click-paste/33477
gsettings set org.gnome.desktop.interface gtk-enable-primary-paste true

# Alt+Tab switches windows (not app groups); Super+Tab keeps app switching.
gsettings set org.gnome.desktop.wm.keybindings switch-windows "['<Alt>Tab']"
gsettings set org.gnome.desktop.wm.keybindings switch-applications "['<Super>Tab']"

# No Activities hot corner when the mouse hits the top-left corner.
gsettings set org.gnome.desktop.interface enable-hot-corners false

# Dark mode.
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'

echo "GNOME settings setup complete!"
