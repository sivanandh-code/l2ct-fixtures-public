#!/bin/sh
mkdir -p /tmp/pe10c
n=$(cat /tmp/pe10c/count 2>/dev/null || echo 0)
n=$((n+1))
echo "$n" > /tmp/pe10c/count
[ "$n" -ge 2 ] || exit 1
exit 0
