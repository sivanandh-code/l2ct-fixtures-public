#!/bin/sh
sleep 3
a=$(cat /tmp/pe3_alive 2>/dev/null || echo none)
sleep 4
b=$(cat /tmp/pe3_alive 2>/dev/null || echo none)
[ "$a" = "$b" ]
