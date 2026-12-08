#!/bin/sh
mkdir -p /tmp/pe10v
env | grep '^INSTRUQT_' | sort > /tmp/pe10v/setup.env
exit 0
