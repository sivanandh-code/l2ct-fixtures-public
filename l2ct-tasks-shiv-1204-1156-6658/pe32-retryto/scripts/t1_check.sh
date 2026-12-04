#!/bin/sh
if [ -f /tmp/pe32-tried ]; then exit 0; fi
touch /tmp/pe32-tried
sleep 60
exit 0
