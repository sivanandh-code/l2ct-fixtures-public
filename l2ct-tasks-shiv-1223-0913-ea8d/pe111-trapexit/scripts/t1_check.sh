#!/bin/sh
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
echo ready > "$tmp"
grep -q ready "$tmp" || exit 1
exit 0
