#!/bin/sh
# the check prints a line on stderr, then says "not done"
echo "__check_rc=0" >&2
exit 1
