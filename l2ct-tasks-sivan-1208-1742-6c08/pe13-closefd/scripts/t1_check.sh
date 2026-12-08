#!/bin/sh
echo "pe13 closing my output now"
exec 1>&- 2>&-
exit 0
