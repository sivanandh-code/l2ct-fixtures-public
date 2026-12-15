#!/bin/sh
printf 'setup \377\376\000\303\050 bytes\n'
printf 'setup err \377\376\n' >&2
exit 1
