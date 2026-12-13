#!/bin/bash
mkdir -p "$HOME/scripts"
for file in "$HOME"/*.sh
do
  [ -f "$file" ] || continue
  cp "$file" "$HOME/scripts/"
  chmod a+r "$HOME/scripts/$(basename "$file")"
done
