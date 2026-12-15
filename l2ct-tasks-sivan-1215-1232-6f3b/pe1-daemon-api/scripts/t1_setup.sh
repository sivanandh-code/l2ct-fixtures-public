#!/bin/sh
setsid sleep 600 &
echo $! > /tmp/pe1-daemon.pid
echo started
exit 0
