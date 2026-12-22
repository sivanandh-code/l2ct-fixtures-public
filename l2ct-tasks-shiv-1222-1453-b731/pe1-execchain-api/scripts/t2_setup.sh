#!/bin/sh
cat > /tmp/pe1-lib.sh <<'EOF'
depth() { if [ "$1" -le 0 ]; then return 0; fi; depth $(( $1 - 1 )); }
finish() { ( ( ( exit "$1" ) ) ); }
EOF
exit 0
