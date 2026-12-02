#!/bin/sh
exec >/tmp/pe18-check2.log 2>&1
echo "checking /tmp/pe18-nope"
test -f /tmp/pe18-nope || exit 1
exit 0
