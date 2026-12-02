#!/bin/sh
d=/tmp/pe19src
mkdir -p $d
i=1
while [ $i -lt 40 ]; do echo ". $d/f$((i+1)).sh" > $d/f$i.sh; i=$((i+1)); done
echo 'exit 1' > $d/f40.sh
. $d/f1.sh
exit 0
