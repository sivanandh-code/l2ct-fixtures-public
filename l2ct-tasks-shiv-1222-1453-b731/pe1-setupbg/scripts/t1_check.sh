#!/bin/sh
pid=$(cat /tmp/pe1-setupsvc.pid 2>/dev/null) || exit 1
kill -0 "$pid" || exit 1
exit 0
