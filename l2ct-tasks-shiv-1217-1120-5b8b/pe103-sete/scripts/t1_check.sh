#!/bin/sh
set -e
echo "step one"
test -f /tmp/pe103-never-created
echo "unreachable"
exit 0
