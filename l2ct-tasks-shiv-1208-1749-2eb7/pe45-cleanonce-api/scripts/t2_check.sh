#!/bin/sh
i=0
while [ ! -f /tmp/pe45-cleanup-runs ] && [ $i -lt 15 ]; do sleep 1; i=$((i+1)); done
sleep 5
n=$(cat /tmp/pe45-cleanup-runs 2>/dev/null | wc -l)
echo "pe45-cleanup-runs=$n"
[ "$n" -le 1 ]
