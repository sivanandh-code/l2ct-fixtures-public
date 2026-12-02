#!/bin/sh
echo starting
kill -SEGV $$
sleep 5
exit 0
