#!/bin/sh
n=$(cat /tmp/pe31-checks 2>/dev/null || echo 0)
n=$((n+1))
echo $n > /tmp/pe31-checks
[ $n -ge 2 ] || exit 1
c=$(wc -l < /tmp/pe31-setup.log)
if [ "$c" -ne 1 ]; then echo "setup ran $c times"; exit 1; fi
exit 0
