#!/bin/sh
sleep 900 &
echo $! > /tmp/pe103-svc.pid
echo "service started"
exit 0
