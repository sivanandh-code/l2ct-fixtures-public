#!/bin/sh
n=$(wc -l < /tmp/pe111-t2-setup.count 2>/dev/null || echo 0)
[ "$n" -eq 1 ] || exit 1
exit 0
