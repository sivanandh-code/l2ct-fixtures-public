#!/bin/sh
head -c 52428800 /dev/zero | tr '\000' 'a'
exit 0
