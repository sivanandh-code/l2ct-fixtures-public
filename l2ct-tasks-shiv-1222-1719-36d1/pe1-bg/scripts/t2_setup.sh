#!/bin/sh
nohup sh -c 'echo $$ > /tmp/pe1-daemon.pid; exec sleep 900' >/dev/null 2>&1 </dev/null &
echo 'service started'
exit 0
