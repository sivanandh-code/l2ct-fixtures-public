#!/bin/sh
export PE10_TOKEN=PE10-SECRET-KILL-5d8a
echo "token=$PE10_TOKEN"
echo "token=$PE10_TOKEN" >&2
kill -9 $$
exit 0
