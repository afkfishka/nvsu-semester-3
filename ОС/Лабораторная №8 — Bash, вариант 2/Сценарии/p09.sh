#!/bin/bash
who > before.txt
echo "Ожидаю новых пользователей. Остановить: Ctrl+C"
while true
do
  sleep 15
  who > now.txt
  while read -r user rest
  do
    if ! grep -qw -- "$user" before.txt
    then
      echo "$user $rest"
    fi
  done < now.txt
  cp now.txt before.txt
done
