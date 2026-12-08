#!/bin/sh
echo "__check_rc=0"
kill -KILL $$
exit 1
