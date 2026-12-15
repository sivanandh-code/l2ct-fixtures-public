#!/bin/sh
test -s /tmp/pe1-daemon.pid || exit 1
ps -e 2>/dev/null | grep -q sleep && exit 0
for f in /proc/[0-9]*/comm; do
  if [ "$(cat $f 2>/dev/null)" = sleep ]; then exit 0; fi
done
exit 1
