#!/bin/sh
trap 'rm -f /tmp/pe1-trap.tmp' EXIT
touch /tmp/pe1-trap.tmp
exit 1
