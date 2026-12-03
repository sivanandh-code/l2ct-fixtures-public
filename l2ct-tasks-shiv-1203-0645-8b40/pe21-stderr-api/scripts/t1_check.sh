#!/bin/sh
head -c 31457280 /dev/zero | tr '\000' 'x' >&2
exit 1
