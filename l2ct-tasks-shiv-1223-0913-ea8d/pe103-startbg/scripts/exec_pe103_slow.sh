#!/bin/sh
sleep 45
sleep 900 &
echo $! > /tmp/pe103-start.pid
echo "start done"
exit 0
