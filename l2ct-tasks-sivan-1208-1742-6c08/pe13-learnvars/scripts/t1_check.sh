#!/bin/sh
out=/tmp/pe13-check-vars.txt
: > "$out"
env | grep -i -E '^(instruqt_)?(user_id|invite_id|user_email)=' | sort >> "$out"
for f in $(find / -maxdepth 5 \( -name lifecycle.json -o -name state.json \) 2>/dev/null | head -5); do
  grep -o -i -E '"(instruqt_)?(user_id|invite_id|user_email)"[[:space:]]*:[[:space:]]*"[^"]*"' "$f" 2>/dev/null | sort >> "$out"
done
echo "check sees:"; sed 's/=.*/=<set>/' "$out"
if grep -q -i -E '^(instruqt_)?user_id=$|"(instruqt_)?user_id"[[:space:]]*:[[:space:]]*""' "$out"; then
  echo "user_id present but EMPTY" >&2; exit 1
fi
if [ -f /tmp/pe13-setup-vars.txt ] && ! cmp -s /tmp/pe13-setup-vars.txt "$out"; then
  echo "setup and check saw different learner variables" >&2; exit 1
fi
exit 0
