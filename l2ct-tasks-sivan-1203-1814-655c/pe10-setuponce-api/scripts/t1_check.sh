#!/bin/sh
n=$(cat /tmp/pe10s/count 2>/dev/null || echo 0)
n=$((n+1))
echo "$n" > /tmp/pe10s/count
runs=$(wc -l < /tmp/pe10s/setup.log)
echo "attempt $n, setup ran $runs times"
[ "$n" -ge 3 ] || exit 1
[ "$runs" -eq 1 ] || exit 1
exit 0
