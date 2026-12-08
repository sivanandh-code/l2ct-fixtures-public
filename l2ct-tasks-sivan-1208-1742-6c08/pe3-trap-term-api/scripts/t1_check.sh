#!/bin/sh
trap '' TERM INT HUP
i=0
while [ $i -lt 120 ]; do
  i=$((i+1))
  echo $i > /tmp/pe3_alive
  sleep 1
done
exit 0
