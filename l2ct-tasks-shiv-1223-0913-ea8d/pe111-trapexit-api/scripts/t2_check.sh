#!/bin/sh
trap 'echo "check finished"' EXIT
test -f /tmp/pe111-never-created || exit 1
exit 0
