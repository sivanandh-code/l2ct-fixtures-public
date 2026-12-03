#!/bin/sh
head -c 31457280 /dev/zero | tr '\0' 'e' >&2
exit 1
