#!/bin/sh
# PE1.9 t1: hand over to a nested shell chain; the last one decides
exec sh -c 'exec sh -c "test -d /tmp"'
