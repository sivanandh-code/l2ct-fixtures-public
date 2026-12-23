#!/bin/sh
# start the service the learner should have started
nohup sleep 600 &
echo $! > /tmp/pe111-svc.pid
echo "service started"
exit 0
