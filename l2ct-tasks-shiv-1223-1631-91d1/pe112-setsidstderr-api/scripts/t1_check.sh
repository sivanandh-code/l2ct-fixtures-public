#!/bin/sh
setsid sh -c 'exec 1>/dev/null; while :; do echo pe112 daemon alive >&2; sleep 5; done' &
echo daemon started, check done
exit 0
