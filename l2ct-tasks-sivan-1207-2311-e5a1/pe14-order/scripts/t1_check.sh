#!/bin/sh
if [ -f /tmp/pe14_t2_setup_ran ]; then exit 1; fi
touch /tmp/pe14_t1_done
exit 0
