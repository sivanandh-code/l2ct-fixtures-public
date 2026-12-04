#!/bin/sh
trap 'echo pe35-term; exit 0' TERM INT HUP
echo pe35-setup-start
i=0
while [ $i -lt 30 ]; do sleep 2 & wait $!; i=$((i+1)); done
exit 0
