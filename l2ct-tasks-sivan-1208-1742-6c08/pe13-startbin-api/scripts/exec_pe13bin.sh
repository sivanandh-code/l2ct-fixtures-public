#!/bin/sh
printf 'start\377\376\000\300\200 bytes\n'
head -c 65536 /dev/urandom
printf '\000end\n'
exit 0
