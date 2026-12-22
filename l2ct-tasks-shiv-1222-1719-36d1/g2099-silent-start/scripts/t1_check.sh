#!/bin/sh
n=$(grep -c '^run ' /tmp/g2099-start.log 2>/dev/null || echo 0)
if [ "$n" != "1" ]; then echo "start script ran $n times"; exit 1; fi
exit 0
