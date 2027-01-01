#!/bin/sh
# SB-R05: from c2, c1.net.sandbox.internal must resolve to an address of network net (10.5.0.0/24) that is not c2's own, and answer there
# (mono/ai/resources/network.md:27)
name="c1.net.sandbox.internal"
ip=$(getent hosts "$name" | awk '{print $1; exit}')
if [ -z "$ip" ]; then echo "sb-r05: $name does not resolve"; exit 1; fi
case "$ip" in 10.5.0.*) ;; *) echo "sb-r05: $name = $ip is not an address of network net (10.5.0.0/24)"; exit 1;; esac
own=$(hostname -I 2>/dev/null)
[ -n "$own" ] || own=$(awk '/32 host LOCAL/ {print p} {p=$2}' /proc/net/fib_trie 2>/dev/null | sort -u | tr '\n' ' ')
if [ -z "$own" ]; then echo "sb-r05: $name = $ip; the own addresses are unknown, not checked"; exit 3; fi
case " $own " in *" $ip "*) echo "sb-r05: $name = $ip is this container's own address"; exit 1;; esac
command -v bash >/dev/null 2>&1 || { echo "sb-r05: $name resolves to $ip; bash is missing, the route was not checked"; exit 3; }
err=$(timeout 5 bash -c "exec 3<>/dev/tcp/$ip/9" 2>&1)
rc=$?
if [ "$rc" -eq 0 ]; then echo "sb-r05: $name = $ip, port 9 open"; exit 0; fi
case "$err" in *refused*) echo "sb-r05: $name = $ip answers (connection refused on port 9)"; exit 0;; esac
echo "sb-r05: $name = $ip gives no answer (exit $rc: $err)"
exit 1
