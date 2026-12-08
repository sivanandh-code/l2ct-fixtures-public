#!/bin/sh
printf 'bad bytes: \377\376\303\050 nul:\000: end\n'
printf '\377\377\377' >&2
exit 3
