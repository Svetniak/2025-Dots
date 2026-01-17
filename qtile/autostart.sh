#!/bin/sh

picom &

xrandr --output HDMI-1-0 --mode 2560x1440 --pos 1920x0
xrandr --output DP-1 --mode 2560x1440 --pos 4480x0
xrandr --output eDP-1 --mode 1920x1080 --pos 0x0
#xrandr --output eDP-1 --off
