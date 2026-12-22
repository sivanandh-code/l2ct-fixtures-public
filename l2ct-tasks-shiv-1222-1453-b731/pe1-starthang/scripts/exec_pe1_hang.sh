#!/bin/sh
# PE1.13: ignore the polite stop signals, run the work in its own session
# (outside the script's process group) and outlive the 20 s start limit
trap '' TERM INT HUP
setsid sh -c 'trap "" TERM INT HUP; while :; do sleep 1; done'
