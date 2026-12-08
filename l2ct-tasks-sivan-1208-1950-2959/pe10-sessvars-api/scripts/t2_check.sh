#!/bin/sh
[ -f /tmp/pe10v/t1.env ] || { echo "t1 env file missing"; exit 1; }
cur=$(env | grep '^INSTRUQT_' | sort)
if [ "$cur" != "$(cat /tmp/pe10v/t1.env)" ]; then echo "INSTRUQT_ variables differ between t1 and t2"; exit 1; fi
exit 0
