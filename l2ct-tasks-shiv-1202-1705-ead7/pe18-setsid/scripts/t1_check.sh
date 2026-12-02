#!/bin/sh
# pe18bgdaemon
setsid sh -c 'while :; do sleep 5; done' &
echo "daemon started"
exit 0
