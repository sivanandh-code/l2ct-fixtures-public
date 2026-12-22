#!/bin/sh
# PE1.9 t2: a sourced helper, 200 levels of recursion, a code from three subshells down
. /tmp/pe1-lib.sh
depth 200
finish 1
exit $?
