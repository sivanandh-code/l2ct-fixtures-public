#!/bin/sh
# MD-R01: the passed variable value overrides the module default (M/hcl/engine/contexts.go:655-678)
v=$(printenv MD_GREETING 2>/dev/null)
[ -n "$v" ] || v=$(tr '\0' '\n' < /proc/1/environ 2>/dev/null | sed -n 's/^MD_GREETING=//p' | head -n 1)
echo "MD-R01 MD_GREETING='$v' (want 'md-passed-r01'; 'md-default-r01' = the default was used)"
[ "$v" = "md-passed-r01" ] && exit 0
exit 1
