#!/bin/sh
# PE1.3: start a small service in the background and leave it running
sh -c 'echo $$ > /tmp/pe1-setupsvc.pid; while :; do sleep 5; done' &
echo "service started"
exit 0
