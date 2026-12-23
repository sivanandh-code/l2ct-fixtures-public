#!/bin/sh
[ -s /tmp/pe111-svc.pid ] && kill -0 "$(cat /tmp/pe111-svc.pid)" 2>/dev/null || exit 1
exit 0
