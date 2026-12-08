#!/bin/sh
head -c 2097152 /dev/urandom
printf '\000\377\376\355\240\200pe45-after-nul'
exit 0
