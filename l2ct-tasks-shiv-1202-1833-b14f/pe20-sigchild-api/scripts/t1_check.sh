#!/bin/sh
sh -c 'trap "" TERM HUP INT; while true; do echo tick; sleep 1; done' &
trap '' TERM
sleep 600
exit 0
