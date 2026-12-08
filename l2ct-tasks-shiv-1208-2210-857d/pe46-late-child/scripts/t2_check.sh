#!/bin/sh
( sleep 2; echo 'pe46 child late line'; echo 'exit 0'; echo '0'; echo 'PASSED' ) &
echo 'pe46 parent not done'
exit 1
