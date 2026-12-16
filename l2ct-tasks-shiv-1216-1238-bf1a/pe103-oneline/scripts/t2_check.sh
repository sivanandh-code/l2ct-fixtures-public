#!/bin/sh
head -c 33554432 /dev/zero | tr '\000' 'y'
exit 1
