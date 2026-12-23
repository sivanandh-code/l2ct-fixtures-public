#!/bin/sh
kill -0 "$(cat /tmp/pe103-start.pid)" || exit 1
exit 0
