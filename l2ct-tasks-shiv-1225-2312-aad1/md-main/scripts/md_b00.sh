#!/bin/sh
# MD-B00: the local module's container exists and the lab reads it through the module's output
v=$(printenv MD_WEB 2>/dev/null)
[ -n "$v" ] || v=$(tr '\0' '\n' < /proc/1/environ 2>/dev/null | sed -n 's/^MD_WEB=//p' | head -n 1)
echo "MD-B00 MD_WEB='$v'"
getent hosts "$v" md-web 2>/dev/null || echo 'MD-B00 (info) no name resolved'
[ -n "$v" ] && exit 0
exit 1
