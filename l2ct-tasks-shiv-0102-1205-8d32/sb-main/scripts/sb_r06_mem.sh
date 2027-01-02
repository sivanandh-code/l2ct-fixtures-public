#!/bin/sh
# SB-R06: resources.memory = 256 (MB) must be the container's memory limit (mono/ai/resources/container.md:49)
if [ -r /sys/fs/cgroup/memory.max ]; then f=/sys/fs/cgroup/memory.max
elif [ -r /sys/fs/cgroup/memory/memory.limit_in_bytes ]; then f=/sys/fs/cgroup/memory/memory.limit_in_bytes
else echo 'sb-r06: no cgroup memory file to read'; exit 3; fi
v=$(cat "$f")
echo "sb-r06: $f = $v (256 MB = 268435456 or 256000000)"
case "$v" in 268435456|256000000) exit 0;; esac
exit 1
