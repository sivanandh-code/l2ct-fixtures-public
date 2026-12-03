#!/bin/sh
nohup sleep 300 &
(sleep 300 &)
echo pe19-setup-done
exit 0
