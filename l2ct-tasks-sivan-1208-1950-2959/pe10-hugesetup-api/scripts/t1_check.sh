#!/bin/sh
test -f /tmp/pe10_setup_marker || { echo "marker missing: setup was cut before its last line"; exit 1; }
exit 0
