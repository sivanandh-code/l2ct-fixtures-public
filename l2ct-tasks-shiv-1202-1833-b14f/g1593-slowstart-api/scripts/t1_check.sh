#!/bin/sh
test -f /tmp/started || { echo 'start script did not finish'; exit 1; }
exit 0
