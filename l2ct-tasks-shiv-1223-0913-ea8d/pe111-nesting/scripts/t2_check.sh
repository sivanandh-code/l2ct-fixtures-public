#!/bin/sh
echo 'exit 1' > /tmp/pe111-quit.sh
helper() { . /tmp/pe111-quit.sh; }
( true )
helper
exit 0
