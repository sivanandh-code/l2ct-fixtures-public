#!/bin/sh
# PE1.2 t2: a setup whose output is not valid text
printf 'setup bytes: \377\376\300\200\n'
head -c 16 /dev/zero
exit 0
