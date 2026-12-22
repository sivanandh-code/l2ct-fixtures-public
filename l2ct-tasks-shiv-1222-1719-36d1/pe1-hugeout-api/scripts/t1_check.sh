#!/bin/sh
head -c 33554432 /dev/zero | tr '\000' 'x'
exit 0
