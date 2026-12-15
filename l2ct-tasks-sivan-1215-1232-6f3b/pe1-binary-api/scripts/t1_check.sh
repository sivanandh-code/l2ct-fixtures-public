#!/bin/sh
printf 'bad \377\376\000\303\050 bytes\n'
printf 'err \377\376\000\303\050 bytes\n' >&2
exit 1
