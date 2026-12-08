#!/bin/sh
printf 'ab'
yes "$(printf '\360\237\230\200')" | head -n 75000 | tr -d '\n'
printf 'c'
exit 1
