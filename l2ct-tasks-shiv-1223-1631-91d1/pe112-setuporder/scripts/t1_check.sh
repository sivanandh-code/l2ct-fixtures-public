#!/bin/sh
if [ -e /tmp/pe112_9_t2_setup_runs ]; then
  echo t2 setup already ran:
  cat /tmp/pe112_9_t2_setup_runs
  exit 1
fi
exit 0
