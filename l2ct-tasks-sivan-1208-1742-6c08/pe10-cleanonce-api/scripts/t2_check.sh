#!/bin/sh
runs=$(cat /tmp/pe10c/cleanup.log 2>/dev/null | wc -l)
echo "cleanup ran $runs times"
[ "$runs" -le 1 ] || exit 1
exit 0
