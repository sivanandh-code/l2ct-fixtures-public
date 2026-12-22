#!/bin/sh
printf 'half on stdout'
printf 'half on stderr' >&2
exit 1
