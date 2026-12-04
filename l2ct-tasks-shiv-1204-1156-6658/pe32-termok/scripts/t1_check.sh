#!/bin/sh
trap 'exit 0' TERM INT HUP
sleep 600 &
wait $!
exit 1
