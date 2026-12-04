#!/bin/sh
head -c 41943040 /dev/zero | tr '\0' 'a'
exit 0
