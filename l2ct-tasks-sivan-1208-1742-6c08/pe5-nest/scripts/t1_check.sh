#!/bin/sh
f() { if [ "$1" -gt 0 ]; then f $(( $1 - 1 )); return $?; fi; return 0; }
f 2000 || exit 1
printf 'helper_ok() { return 0; }\n' > /tmp/pe5-lib.sh
. /tmp/pe5-lib.sh
helper_ok || exit 1
( ( ( ( ( test -d /tmp ) ) ) ) ) || exit 1
sh -c 'sh -c "sh -c true"'
