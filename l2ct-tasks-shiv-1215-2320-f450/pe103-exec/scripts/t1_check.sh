#!/bin/sh
echo "checking /tmp with exec"
exec sh -c 'test -d /tmp'
