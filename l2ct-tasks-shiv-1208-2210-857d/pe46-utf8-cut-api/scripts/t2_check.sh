#!/bin/sh
printf 'a'
yes "$(printf '\342\202\254')" | head -n 100000 | tr -d '\n'
exit 1
