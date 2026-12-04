#!/bin/bash
if [[ -f /tmp/pe27-ok && "$(cat /tmp/pe27-ok)" == "ok" ]]; then
  exit 0
fi
exit 1
