#!/bin/sh
head -c 1000000 /dev/urandom
printf '\000\377\376\300\200 pe28-tail'
exit 1
