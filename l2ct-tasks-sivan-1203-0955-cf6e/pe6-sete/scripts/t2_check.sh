#!/bin/sh
set -eu
PE6_VAL="${PE6_UNSET_VAR:-fallback}"
grep -q pe6-not-there /etc/hostname
echo unreachable
