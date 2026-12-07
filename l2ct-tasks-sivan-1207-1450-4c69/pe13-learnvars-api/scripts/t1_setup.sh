#!/bin/sh
out=/tmp/pe13-setup-vars.txt
: > "$out"
env | grep -i -E '^(instruqt_)?(user_id|invite_id|user_email)=' | sort >> "$out"
for f in $(find / -maxdepth 5 \( -name lifecycle.json -o -name state.json \) 2>/dev/null | head -5); do
  grep -o -i -E '"(instruqt_)?(user_id|invite_id|user_email)"[[:space:]]*:[[:space:]]*"[^"]*"' "$f" 2>/dev/null | sort >> "$out"
done
exit 0
