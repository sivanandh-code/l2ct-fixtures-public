#!/bin/sh
sleep 3
for p in /proc/[0-9]*; do
  if tr '\000' ' ' < "$p/cmdline" 2>/dev/null | grep -q "pe18$(echo sig)loop"; then
    echo "still running: $p"
    exit 1
  fi
done
exit 0
