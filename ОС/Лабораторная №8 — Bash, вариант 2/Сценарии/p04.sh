#!/bin/bash
echo "Введите текст в начало:"
read -r first
echo "Введите текст в конец:"
read -r last
echo "$first" > "$1"
cat "$2" >> "$1"
echo "$last" >> "$1"
cat "$1"
