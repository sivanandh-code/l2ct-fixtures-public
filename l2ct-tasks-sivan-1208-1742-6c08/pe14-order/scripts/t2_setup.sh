#!/bin/sh
touch /tmp/pe14_t2_setup_ran
if [ -f /tmp/pe14_t1_done ]; then echo ok > /tmp/pe14_order; else echo early > /tmp/pe14_order; fi
exit 0
