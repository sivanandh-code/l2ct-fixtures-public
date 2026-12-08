#!/bin/sh
exec >/dev/null 2>&1
echo this line is hidden
test -f /tmp/pe6-never-created
