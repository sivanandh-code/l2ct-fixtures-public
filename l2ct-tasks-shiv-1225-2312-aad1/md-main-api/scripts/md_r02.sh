#!/bin/sh
# MD-R02: module "off" has disabled = true, so its container (alias md-ghost) must not exist
if getent hosts md-ghost; then echo 'MD-R02: md-ghost resolves: the disabled module has a container'; exit 1; fi
echo 'MD-R02: md-ghost does not resolve (no container)'
exit 0
