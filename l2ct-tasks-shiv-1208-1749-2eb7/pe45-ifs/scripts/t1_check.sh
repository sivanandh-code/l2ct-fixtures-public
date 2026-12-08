#!/bin/sh
# split a version string on digits; nothing is installed, so fail
IFS='0123456789'
set -- $(cat /tmp/pe45-version 2>/dev/null)
exit 1
