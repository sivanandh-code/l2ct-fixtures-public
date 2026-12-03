#!/bin/sh
head -c 41943040 /dev/zero | tr '\000' 'a'
exit 0
