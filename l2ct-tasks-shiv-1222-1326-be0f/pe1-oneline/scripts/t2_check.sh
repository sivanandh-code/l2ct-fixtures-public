#!/bin/sh
# PE1.7 t2: one 200 KB line with no newline, then a plain failure
head -c 204800 /dev/zero | tr '\000' 'b'
exit 1
