#!/bin/sh
setsid sleep 600 </dev/null >/dev/null 2>&1 &
sleep 2
exit 0
