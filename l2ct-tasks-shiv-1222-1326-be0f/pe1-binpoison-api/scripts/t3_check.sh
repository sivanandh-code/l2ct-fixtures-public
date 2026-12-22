#!/bin/sh
# PE1.2 t3: the same bytes on a passing check
printf 'pass bytes: \377\376\300\200\n'
head -c 32 /dev/zero
exit 0
