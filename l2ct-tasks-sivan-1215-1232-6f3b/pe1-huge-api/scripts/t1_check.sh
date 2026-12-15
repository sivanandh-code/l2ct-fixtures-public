#!/bin/sh
grep -q ready /tmp/pe1-huge || exit 1
exit 0
