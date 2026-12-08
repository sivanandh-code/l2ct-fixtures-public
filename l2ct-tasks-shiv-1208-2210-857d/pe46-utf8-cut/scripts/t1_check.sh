#!/bin/sh
printf 'a'
yes "$(printf '\303\251')" | head -n 150000 | tr -d '\n'
exit 1
