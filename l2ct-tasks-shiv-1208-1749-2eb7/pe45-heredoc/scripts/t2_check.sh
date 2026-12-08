#!/bin/sh
# the closing word is indented, so the here-document runs to the end of the script
grep -q pe45-present <<EOF
pe45-present
  EOF
