#!/bin/sh
cat > /tmp/pe111-lib.sh <<'EOF'
add() {
  cat <<EOF2
sum=$(( $(echo 1) + $( (echo 2) ) ))
EOF2
}
depth() { if [ "$1" -gt 0 ]; then depth $(( $1 - 1 )); else echo bottom; fi; }
EOF
. /tmp/pe111-lib.sh
[ "$(add)" = "sum=3" ] || exit 1
[ "$(depth 300)" = "bottom" ] || exit 1
q=$(sh -c 'sh -c "echo nested-ok"')
[ "$q" = "nested-ok" ] || exit 1
( ( ( ( ( true ) ) ) ) ) || exit 1
exit 0
