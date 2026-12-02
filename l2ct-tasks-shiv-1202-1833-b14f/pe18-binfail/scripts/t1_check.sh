#!/bin/sh
printf 'bad bytes: \377\376\000\300\200 end\n'
printf '\000\000\377' 1>&2
exit 5
