#!/bin/sh
yes "pe10 setup output line aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa" | head -c 41943040
echo
echo done > /tmp/pe10_out_marker
exit 0
