#!/usr/bin/env bash

awk '
/^[[:space:]]*#/ { next }
/^[[:space:]]*bindsym/ {
  sub(/^[[:space:]]*bindsym[[:space:]]*/, "")
  gsub(/exec --no-startup-id /, "→ ")
  gsub(/exec /, "→ ")
  print
}
' ~/.config/i3/config | rofi -dmenu -i -p "i3 Keybinds"
