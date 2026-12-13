#!/bin/bash
echo "Введите имена пользователей:"
read -r names
who > sessions.txt
for name in $names
do
  grep -w -- "$name" sessions.txt
done
