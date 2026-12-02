#!/bin/sh
cat > /tmp/pe19chain.sh <<'EOF'
n=$1
if [ "$n" -le 0 ]; then exit 0; fi
exec sh /tmp/pe19chain.sh $((n-1))
EOF
sh /tmp/pe19chain.sh 200
