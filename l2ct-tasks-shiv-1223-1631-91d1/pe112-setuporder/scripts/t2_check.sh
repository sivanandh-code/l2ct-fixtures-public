#!/bin/sh
n=$(wc -l < /tmp/pe112_9_t2_setup_runs 2>/dev/null || echo 0)
echo t2 setup ran $n times
[ $n -eq 1 ]
