#!/bin/sh
exec >/tmp/pe18-check.log 2>&1
echo "checking the root folder"
test -d /root
