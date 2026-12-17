#!/bin/sh
head -c 204800 /dev/zero | tr '\000' 'x'
exit 0
