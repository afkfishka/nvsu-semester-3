#!/bin/bash
select month in Январь Февраль Март Апрель Май Июнь Июль Август Сентябрь Октябрь Ноябрь Декабрь
do
  case "$REPLY" in
    2) echo 28 ;;
    4|6|9|11) echo 30 ;;
    *) echo 31 ;;
  esac
  break
done
