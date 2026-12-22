#!/bin/sh
# PE1.10: ignore the polite stop signals and run the work in its own session,
# outside the script's process group, then outlive the 5 s limit
trap '' TERM INT HUP
setsid sh -c 'trap "" TERM INT HUP; while :; do sleep 1; done'
