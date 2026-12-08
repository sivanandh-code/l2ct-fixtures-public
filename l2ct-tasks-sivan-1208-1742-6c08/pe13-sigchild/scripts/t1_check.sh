#!/bin/sh
sh -c 'trap "" TERM INT HUP; while :; do echo tick; sleep 1; done' &
trap 'exit 143' TERM
sleep 600
