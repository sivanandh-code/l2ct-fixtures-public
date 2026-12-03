#!/bin/sh
sleep 8
if [ ! -f /tmp/pe31-shared ]; then echo 'shared file removed by t1 cleanup'; exit 1; fi
exit 0
