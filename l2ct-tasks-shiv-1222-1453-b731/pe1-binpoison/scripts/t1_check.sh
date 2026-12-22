#!/bin/sh
# PE1.2 t1: invalid UTF-8 and NUL bytes on stdout and stderr, then a plain failure
printf 'bad bytes: \377\376\300\200 end\n'
head -c 32 /dev/zero
printf '\n'
printf 'stderr bad: \377\300\n' >&2
head -c 8 /dev/zero >&2
exit 1
