#!/bin/sh
# PE1.9 t3: hand over to a shell that fails on purpose
exec sh -c 'exit 1'
