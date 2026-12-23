#!/bin/sh
sleep 3
n=$(wc -l < /root/.g575/cleanup_t1 2>/dev/null || echo 0)
if [ "$n" -ne 1 ]; then echo "t1 cleanup ran $n times"; exit 1; fi
exit 0
