#!/usr/bin/env bash
# Apply pre-configured Lua monitor profiles.

set -u

iDIR="$HOME/.config/swaync/images"
SCRIPTSDIR="$HOME/.config/hypr/scripts"
monitor_dir="$HOME/.config/hypr/Monitor_Profiles"
target="$HOME/.config/hypr/monitors.lua"
backup_dir="$monitor_dir/.backups"
rofi_theme="$HOME/.config/rofi/config-Monitors.rasi"

# Close an existing Rofi instance.
if pidof rofi >/dev/null; then
    pkill rofi
fi

# Find available Lua profiles.
mapfile -t profiles < <(
    find "$monitor_dir" -maxdepth 1 -type f -name '*.lua' \
        -printf '%f\n' | sort -V
)

if (( ${#profiles[@]} == 0 )); then
    notify-send "Monitor Profiles" "No Lua monitor profiles found."
    exit 1
fi

msg="This will replace your active monitors.lua configuration."

chosen_file=$(
    printf '%s\n' "${profiles[@]}" |
        rofi -i -dmenu -config "$rofi_theme" -mesg "$msg"
)

# User cancelled the menu.
[[ -z "$chosen_file" ]] && exit 0

full_path="$monitor_dir/$chosen_file"

# Ensure the selected profile exists.
if [[ ! -f "$full_path" ]]; then
    notify-send "Monitor Profiles" "Selected profile was not found."
    exit 1
fi

# Back up the current configuration.
mkdir -p "$backup_dir"
backup_file="$backup_dir/monitors-$(date +%Y%m%d-%H%M%S).lua"

if ! cp -a "$target" "$backup_file"; then
    notify-send "Monitor Profiles" "Could not back up monitors.lua."
    exit 1
fi

# Apply the selected profile.
if ! cp "$full_path" "$target"; then
    notify-send "Monitor Profiles" "Could not apply the selected profile."
    exit 1
fi

# Reload Hyprland.
if ! hyprctl reload; then
    cp "$backup_file" "$target"
    hyprctl reload
    notify-send "Monitor Profiles" "Reload failed. Previous profile restored."
    exit 1
fi

# Check for configuration errors.
config_errors=$(hyprctl configerrors 2>&1)

if [[ -n "$config_errors" ]]; then
    cp "$backup_file" "$target"
    hyprctl reload
    notify-send "Monitor Profiles" "Invalid profile. Previous profile restored."
    exit 1
fi

notify-send -u low -i "$iDIR/ja.png" \
    "${chosen_file%.lua}" "Monitor Profile Loaded"

# Refresh existing desktop components.
"$SCRIPTSDIR/RefreshNoWaybar.sh" &
