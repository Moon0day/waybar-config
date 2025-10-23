#!/bin/bash
THEME_DIR="$HOME/.config/waybar/themes"
WAYBAR_STYLE="$HOME/.config/waybar/style.css"
themes=($(ls "$THEME_DIR"/*.css | xargs -n1 basename))
selected=$(printf "%s\n" "${themes[@]}" | wofi --dmenu --prompt "Select Theme")
[ -z "$selected" ] && exit
cp "$THEME_DIR/$selected" "$WAYBAR_STYLE"
pkill waybar && waybar &
disown
