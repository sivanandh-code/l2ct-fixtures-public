#!/bin/sh
# MD-R01 control: the module default (no override) reaches c1 through module.app.output.color
v=$(printenv MD_COLOR 2>/dev/null)
[ -n "$v" ] || v=$(tr '\0' '\n' < /proc/1/environ 2>/dev/null | sed -n 's/^MD_COLOR=//p' | head -n 1)
echo "MD-R01 control MD_COLOR='$v' (want 'md-default-color')"
[ "$v" = "md-default-color" ] && exit 0
exit 1
