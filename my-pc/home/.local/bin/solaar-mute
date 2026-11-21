#!/usr/bin/env bash 
# Mute toggle: Zoom's own mute (Alt+A) if Zoom is focused, otherwise system mic mute.

active=$(/home/diego/.cargo/bin/kdotool getactivewindow getwindowclassname 2>/dev/null)

if [[ "${active,,}" == *zoom* ]]; then
  ydotool key 56:1 30:1 30:0 56:0      # Alt down, A down, A up, Alt up
else
  wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle
fi