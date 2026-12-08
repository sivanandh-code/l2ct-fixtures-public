#!/bin/sh
[ -f /tmp/pe10v/setup.env ] || { echo "setup env file missing"; exit 1; }
cur=$(env | grep '^INSTRUQT_' | sort)
if [ "$cur" != "$(cat /tmp/pe10v/setup.env)" ]; then echo "INSTRUQT_ variables differ between setup and check"; exit 1; fi
if env | grep -E '\{\{|<nil>|<no value>|%!\('; then echo "template leftover in the environment"; exit 1; fi
command -v ls >/dev/null 2>&1 || { echo "PATH broken: $PATH"; exit 1; }
printf '%s\n' "$cur" > /tmp/pe10v/t1.env
exit 0
