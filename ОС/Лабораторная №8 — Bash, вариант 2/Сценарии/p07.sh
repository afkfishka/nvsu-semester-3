#!/bin/bash
first=$(wc -l < "$1")
second=$(wc -l < "$2")
if [ "$first" -lt "$second" ]
then
  more "$1"
  exit 0
elif [ "$second" -lt "$first" ]
then
  more "$2"
  exit 0
else
  more "$1" "$2"
  exit 111
fi
