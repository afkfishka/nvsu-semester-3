#!/bin/bash
echo "Введите текст:"
read -r text
echo "$text" > "$1"
date >> "$1"
cat "$1"
