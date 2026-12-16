#!/usr/bin/env bash

OBS=(/usr/local/bin/obs-cmd --websocket obsws://localhost:4455/AzMdRpdGVROIlYup)


if "${OBS[@]}" scene current | grep -q "Logi Cam"; then
    "${OBS[@]}" scene switch "Laptop Cam" 
else 
    "${OBS[@]}" scene switch "Logi Cam"
fi