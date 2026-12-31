#!/usr/bin/env bash
# Apply the macOS settings that live in `defaults` instead of a dotfile. Safe to rerun.
# Quit AltTab and Rectangle first: a running app overwrites imported preferences on exit.
set -euo pipefail
dir=$(cd "$(dirname "$0")" && pwd)

# Dock: hide automatically
defaults write com.apple.dock autohide -bool true
killall Dock

# Alacritty: move the Quit menu items off Cmd+Q (Cmd+Q asks first, see alacritty.toml)
defaults write org.alacritty NSUserKeyEquivalents -dict \
    "Quit alacritty" '@~^$q' "Quit and Keep Windows" '@~^$w'

# AltTab and Rectangle preferences tracked next to this script
defaults import com.lwouis.alt-tab-macos "$dir/alttab.plist"
defaults import com.knollsoft.Rectangle "$dir/rectangle.plist"
