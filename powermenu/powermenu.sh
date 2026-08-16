#!/bin/bash

options="⏻ Power Off\n Reboot\n Suspend\n Logout"

chosen=$(echo -e "$options" | rofi -dmenu \
    -theme ~/.config/rofi/powermenu/powermenu.rasi \
    -theme-str 'inputbar { enabled: false; }')

case "$chosen" in
    "⏻ Power Off")
        loginctl poweroff
        ;;
    " Reboot")
        loginctl reboot
        ;;
    " Suspend")
        loginctl suspend 2>/dev/null || pm-suspend || zzz
        ;;
    " Logout")
        # swaymsg exit
        hyprctl dispatch 'hl.dsp.exit()'
        ;;
esac
