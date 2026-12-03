#!/bin/sh
echo before-stop
kill -STOP $$
echo after-stop
exit 0
