#!/bin/sh
touch /tmp/pe1a
trap 'rm -f /tmp/pe1a; echo trap-ran' EXIT
exit 0
