#!/bin/sh
# Every variable that looks like a host or URL must have no empty name part.
bad=$(env | grep -iE 'ingress|host|url|domain|instruqt' | grep -E '=[-.]|://[-.]|\.\.|-\.' | cut -c1-200)
if [ -n "$bad" ]; then
  echo "malformed host variable: $bad"
  exit 1
fi
exit 0
