#!/bin/sh
head -c 20000000 /dev/zero | tr '\000' 'a'
exit 1
