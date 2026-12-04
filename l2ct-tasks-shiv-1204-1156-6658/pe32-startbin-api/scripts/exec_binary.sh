#!/bin/sh
head -c 2097152 /dev/urandom
printf '\377\376\000\n'
exit 0
