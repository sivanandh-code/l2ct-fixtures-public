#!/bin/sh
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
echo ok > "$tmp"
grep -q ok "$tmp"
