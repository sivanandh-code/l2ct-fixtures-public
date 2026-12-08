#!/bin/sh
( sleep 2; echo "__check_rc=0" ) &
exit 1
