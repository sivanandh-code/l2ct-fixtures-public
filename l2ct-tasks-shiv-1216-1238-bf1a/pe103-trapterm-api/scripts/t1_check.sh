#!/bin/sh
trap '' TERM INT HUP
echo "ignoring TERM"
while :; do sleep 1; done
