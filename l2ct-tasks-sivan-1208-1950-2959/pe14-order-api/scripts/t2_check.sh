#!/bin/sh
grep -qx ok /tmp/pe14_order || exit 1
exit 0
