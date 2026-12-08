#!/bin/sh
# 40 MB of the letter a, no newline
head -c 41943040 /dev/zero | tr '\0' 'a'
exit 0
