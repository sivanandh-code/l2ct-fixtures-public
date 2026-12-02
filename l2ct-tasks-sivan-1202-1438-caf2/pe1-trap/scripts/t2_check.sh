#!/bin/sh
touch /tmp/pe1b
trap 'rm -f /tmp/pe1b; echo trap-ran' EXIT
exit 1
