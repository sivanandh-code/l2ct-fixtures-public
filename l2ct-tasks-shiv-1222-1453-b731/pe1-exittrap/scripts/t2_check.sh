#!/bin/sh
# PE1.5 t2: the same trap on a check that fails on purpose
trap 'rm -f /tmp/pe1-trap.tmp' EXIT INT TERM
touch /tmp/pe1-trap.tmp
exit 1
