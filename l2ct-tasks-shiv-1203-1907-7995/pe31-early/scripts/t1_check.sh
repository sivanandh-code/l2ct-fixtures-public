#!/bin/sh
if [ -f /tmp/pe31-t2-setup ]; then echo 't2 setup ran early'; exit 1; fi
exit 0
