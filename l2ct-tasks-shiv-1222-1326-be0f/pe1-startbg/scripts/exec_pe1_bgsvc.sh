#!/bin/sh
# PE1.11: start a service for the lab and leave it running, as start scripts do
sh -c 'echo $$ > /tmp/pe1-startsvc.pid; while :; do sleep 5; done' &
echo "service started"
exit 0
