#!/bin/sh
# PE1.4 t2: keep a log file of the check, then fail on purpose
exec >/tmp/pe1-check.log 2>&1
echo "checking the config"
exit 1
