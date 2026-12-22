#!/bin/bash
[[ -e /tmp/pe1-forbidden ]] && { echo 'the file is still there'; exit 1; }
exit 0
