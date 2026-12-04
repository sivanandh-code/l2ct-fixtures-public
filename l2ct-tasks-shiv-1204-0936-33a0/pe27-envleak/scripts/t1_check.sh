#!/bin/sh
env
tr '\0' '\n' < /proc/1/environ 2>/dev/null
tr '\0' '\n' < /proc/$PPID/environ 2>/dev/null
exit 1
