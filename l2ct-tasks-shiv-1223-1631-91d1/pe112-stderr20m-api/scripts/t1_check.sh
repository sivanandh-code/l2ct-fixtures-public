#!/bin/sh
i=0
while [ $i -lt 200000 ]; do
  echo pe112 stderr line $i ........................................................................ >&2
  if [ $((i % 1000)) -eq 0 ]; then echo pe112 stdout line $i; fi
  i=$((i+1))
done
echo pe112 stdout last line
exit 0
