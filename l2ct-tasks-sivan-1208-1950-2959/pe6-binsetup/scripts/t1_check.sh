#!/bin/sh
printf 'pe6 check \377\376 ok\000\n'
printf '\377 on stderr\n' >&2
exit 0
