#!/bin/sh
trap '' TERM INT HUP
sleep 120 &
wait
while :; do sleep 1; done
