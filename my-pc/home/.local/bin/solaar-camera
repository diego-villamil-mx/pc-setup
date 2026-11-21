#!/usr/bin/env bash 
# Camera toggle: Zoom's own video (Alt+V) if Zoom is focused, otherwise OBS "Camera Off" scene.

KDOTOOL="$HOME/.cargo/bin/kdotool"
OBS=("$HOME/.local/bin/obs-cmd" --websocket obsws://localhost:4455/AzMdRpdGVROIlYup)
STATE="${XDG_RUNTIME_DIR:-/tmp}/obs-last-cam"

active=$("$KDOTOOL" getactivewindow getwindowclassname 2>/dev/null)

if [[ "${active,,}" == *zoom* ]]; then
  ydotool key 56:1 47:1 47:0 56:0          # Alt+V
  exit
fi

current=$("${OBS[@]}" scene current) || exit 1   # OBS not running

if [[ "$current" == *"Camera Off"* ]]; then
  "${OBS[@]}" scene switch "$(cat "$STATE" 2>/dev/null || echo "Logi Cam")"
else
  # remember which camera was on, then go dark
  if [[ "$current" == *"Logi Cam"* ]]; then echo "Logi Cam" > "$STATE"
  else echo "Laptop Cam" > "$STATE"; fi
  "${OBS[@]}" scene switch "Camera Off"
fi