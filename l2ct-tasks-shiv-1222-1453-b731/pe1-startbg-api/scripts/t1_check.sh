#!/bin/sh
pid=$(cat /tmp/pe1-startsvc.pid 2>/dev/null) || exit 1
kill -0 "$pid" || exit 1
exit 0
