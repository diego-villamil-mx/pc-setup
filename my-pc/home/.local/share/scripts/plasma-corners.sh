#!/usr/bin/env bash
# Fedora uses qdbus-qt6 .... Ubuntu algo parecido pero diferente
QDBUS=$(command -v qdbus-qt6 || command -v qdbus6)
"$QDBUS" org.kde.plasmashell /PlasmaShell evaluateScript \
  "$(cat "$(dirname "$(readlink -f "$0")")/plasma-corners.js")"