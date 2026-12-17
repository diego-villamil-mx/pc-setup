#!/usr/bin/env bash
# kshortcut <component> <shortcut>: trigger a Plasma global shortcut

qdbus=$(command -v qdbus6 || command -v qdbus-qt6)
"$qdbus" org.kde.kglobalaccel "/component/$1" invokeShortcut "$2"