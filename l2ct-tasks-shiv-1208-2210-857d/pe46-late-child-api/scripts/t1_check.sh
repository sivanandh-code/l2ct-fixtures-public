#!/bin/sh
( sleep 2; echo 'pe46 child late line'; echo 'exit 1'; echo '1'; echo 'FAILED' ) &
echo 'pe46 parent passes'
exit 0
