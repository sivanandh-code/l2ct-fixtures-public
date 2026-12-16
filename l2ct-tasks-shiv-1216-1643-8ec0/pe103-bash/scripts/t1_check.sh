#!/bin/bash
set -euo pipefail
items=(alpha beta gamma)
if [[ ${#items[@]} -eq 3 && ${items[1]} == b* ]]; then
  echo "bash features ok"
  exit 0
fi
exit 1
