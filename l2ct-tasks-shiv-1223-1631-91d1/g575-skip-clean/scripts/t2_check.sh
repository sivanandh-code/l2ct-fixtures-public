#!/bin/sh
sleep 3
if [ ! -f /root/.g575/skip_cleanup ]; then echo "no cleanup after skip"; exit 1; fi
exit 0
