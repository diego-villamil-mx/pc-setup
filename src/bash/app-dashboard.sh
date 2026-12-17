#!/usr/bin/env bash
# app-dashboard: open Plasma's Application Dashboard, whatever its widget number is

config=$HOME/.config/plasma-org.kde.plasma.desktop-appletsrc
id=""

while read -r line; do
    # Section headers look like: [Containments][2][Applets][391]
    if [[ $line =~ ^\[Containments\]\[[0-9]+\]\[Applets\]\[([0-9]+)\]$ ]]; then
        current=${BASH_REMATCH[1]}
    elif [[ $line == "plugin=org.kde.plasma.kickerdash" ]]; then
        id=$current
        break
    fi
done < "$config"

if [[ -z $id ]]; then
    echo "No Application Dashboard widget found"
    exit 1
fi

#echo "widget $id"
kshortcut plasmashell "activate widget $id"