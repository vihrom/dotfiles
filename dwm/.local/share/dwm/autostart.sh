#!/bin/sh

# Kill existing instances to prevent duplicates
for app in xkb-switch xss-lock picom pipewire pipewire-pulse wireplumber dwmblocks volume-watch; do
	pkill -u "$USER" -x "$app"
done
sleep 0.2

# Refresh the xkb block (signal 11 = RTMIN+11 = 45) on layout change
xkb-switch -W | while read -r _; do pkill -45 -u "$USER" -x dwmblocks; done &

xset s 600 600
xset dpms 0 0 900
xss-lock --transfer-sleep-lock -- slock &

xwallpaper --stretch ~/pics/wallpapers/wallpaper.png
picom -b

pipewire &
sleep 0.5
pipewire-pulse &
wireplumber &
~/.local/bin/volume-watch &

dwmblocks &
(sleep 15; pkill -42 -u "$USER" -x dwmblocks) &
