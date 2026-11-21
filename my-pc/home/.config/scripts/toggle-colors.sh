#!/bin/bash

LIGHT_THEME="org.kde.breeze.desktop"
DARK_THEME="org.kde.breezedark.desktop"

set_konsole_profile() {
    for svc in $(qdbus6 | grep -o 'org.kde.konsole-[0-9]*'); do
        for s in $(qdbus6 "$svc" | grep '^/Sessions/'); do
            qdbus6 "$svc" "$s" org.kde.konsole.Session.setProfile "$1"
        done
    done
}

# $(kreadconfig5 --file kdeglobals ...)
current_theme=$(kreadconfig5 --group "KDE" --key "LookAndFeelPackage")

if [[ $current_theme == $LIGHT_THEME ]]; then
    lookandfeeltool -a $DARK_THEME
    set_konsole_profile "DX"
    gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
    # plasma-apply-colorscheme BreezeDark
    echo "Switched to Dark Mode"
else 
    lookandfeeltool -a $LIGHT_THEME
    gsettings set org.gnome.desktop.interface color-scheme 'prefer-light' 
    set_konsole_profile "LightDX"
    # plasma-apply-colorscheme BreezeLight
    echo "Switched to Light Mode"
fi

# Optional: killall plasmashell && kstart5 plasmashell

