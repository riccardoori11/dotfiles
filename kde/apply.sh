#!/usr/bin/env bash
# Apply KDE Plasma preferences one key at a time. The full KDE config files mix
# preferences with screen and device ids, so they are not copied between machines.
set -euo pipefail

set_key() { # file key value group...
    local file="$1" key="$2" value="$3" groups=() group
    shift 3
    for group in "$@"; do groups+=(--group "$group"); done
    kwriteconfig6 --file "$file" "${groups[@]}" --key "$key" -- "$value"
}

plasma-apply-lookandfeel --apply org.kde.breezedark.desktop
plasma-apply-wallpaperimage /usr/share/wallpapers/Autumn/ || echo "Could not set the wallpaper"

set_key kdeglobals AnimationDurationFactor 0 KDE
set_key kdeglobals UseSystemBell true General

# Windows and desktops
set_key kwinrc Number 3 Desktops
set_key kwinrc Rows 1 Desktops
set_key kwinrc shakecursorEnabled false Plugins
set_key kwinrc Mode Constant NightColor

# Mouse: no acceleration curve
set_key kcminputrc X11LibInputXAccelProfileFlat true Mouse
set_key kcminputrc XLbInptPointerAcceleration 0.2 Mouse
set_key kcminputrc NumLock 0 Keyboard

# Power: never dim on AC, never suspend automatically
set_key powerdevilrc DimDisplayWhenIdle false AC Display
set_key powerdevilrc DimDisplayIdleTimeoutSec -1 AC Display
set_key powerdevilrc AutoSuspendAction 0 AC SuspendAndShutdown
set_key powerdevilrc AutoSuspendAction 0 Battery SuspendAndShutdown
set_key powerdevilrc TurnOffDisplayWhenIdle false Battery Display
set_key powerdevilrc TurnOffDisplayIdleTimeoutSec -1 Battery Display

# Konsole: bare window with the "Profile 1" profile
set_key konsolerc MenuBar Disabled "<default>" # top of the file, no section
set_key konsolerc DefaultProfile "Profile 1.profile" "Desktop Entry"
set_key konsolerc RemoveWindowTitleBarAndFrame true KonsoleWindow
set_key konsolerc TabBarVisibility AlwaysHideTabBar TabBar
