#!/bin/sh
( sleep 3; echo 'a late line, written after the script ended' ) &
echo 'main part done'
exit 0
