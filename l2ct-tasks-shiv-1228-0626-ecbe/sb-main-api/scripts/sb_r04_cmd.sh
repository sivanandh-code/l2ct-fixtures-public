#!/bin/sh
# SB-R04: container command = ["sleep", "86399"] must run inside the container (mono/ai/resources/container.md:13)
for d in /proc/[0-9]*; do
  if [ "$(tr '\0' ' ' < "$d/cmdline" 2>/dev/null)" = "sleep 86399 " ]; then echo "sb-r04 command: runs as process ${d#/proc/}"; exit 0; fi
done
echo "sb-r04 command: no process runs 'sleep 86399' (the container's command)"
exit 1
