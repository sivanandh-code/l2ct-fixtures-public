#!/bin/sh
yes 'é' | tr -d '\n' | head -c 300001
exit 0
