#!/bin/sh
cat > /tmp/pe20r.sh <<'EOF'
n=$1
if [ "$n" -ge 500 ]; then exit 0; fi
sh /tmp/pe20r.sh $((n+1))
exit $?
EOF
sh /tmp/pe20r.sh 0
exit $?
