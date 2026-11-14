#!/bin/sh

export PATH="$HOME/.local/bin:$PATH"
xrdb -merge ~/.Xresources
exec dbus-run-session -- dwm
