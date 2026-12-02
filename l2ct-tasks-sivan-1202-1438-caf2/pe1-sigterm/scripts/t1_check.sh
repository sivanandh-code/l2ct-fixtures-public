#!/bin/sh
trap '' TERM INT HUP
sleep 600 &
wait $!
sleep 600
exit 0
