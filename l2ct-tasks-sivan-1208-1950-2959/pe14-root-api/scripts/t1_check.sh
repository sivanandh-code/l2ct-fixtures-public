#!/bin/sh
u=$(id -u); g=$(id -g)
echo "uid=$u gid=$g"
[ "$u" = 0 ] && [ "$g" = 0 ] || exit 1
exit 0
