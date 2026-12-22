#!/bin/sh
# PE1.7 t3: one 30 MB line with no newline, then success
head -c 31457280 /dev/zero | tr '\000' 'a'
exit 0
