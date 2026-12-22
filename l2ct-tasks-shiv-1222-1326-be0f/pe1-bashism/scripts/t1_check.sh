#!/bin/bash
# PE1.6: a bash script, as most authors write them
set -euo pipefail
arr=(alpha beta)
if [[ "${arr[1]}" == "beta" ]] && echo ok | grep -q ok; then
  exit 0
fi
exit 1
