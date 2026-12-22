#!/bin/sh
# PE1.5 t1: a check that tidies up after itself
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
echo ok > "$tmp"
grep -q ok "$tmp"
