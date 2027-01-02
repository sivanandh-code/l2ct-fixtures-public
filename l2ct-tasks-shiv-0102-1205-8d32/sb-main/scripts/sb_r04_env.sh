#!/bin/sh
# SB-R04: container environment = { L2CT_SB_ENV = "sb-r04-value" } must be visible inside the container (mono/ai/resources/container.md:14)
want="sb-r04-value"
if [ "${L2CT_SB_ENV:-}" = "$want" ]; then echo "sb-r04 env: set in the check's own environment"; exit 0; fi
for d in /proc/[0-9]*; do
  if tr '\0' '\n' < "$d/environ" 2>/dev/null | grep -qx "L2CT_SB_ENV=$want"; then echo "sb-r04 env: set in process ${d#/proc/}"; exit 0; fi
done
echo "sb-r04 env: L2CT_SB_ENV=$want is in no process of the container (own value: ${L2CT_SB_ENV:-unset})"
exit 1
