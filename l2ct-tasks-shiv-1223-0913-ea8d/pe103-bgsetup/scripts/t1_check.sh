#!/bin/sh
kill -0 "$(cat /tmp/pe103-svc.pid)" || exit 1
exit 0
