#!/bin/sh
for p in /proc/[0-9]*; do
  if [ "$(cat "$p/comm" 2>/dev/null)" = sleep ]; then exit 0; fi
done
exit 1
