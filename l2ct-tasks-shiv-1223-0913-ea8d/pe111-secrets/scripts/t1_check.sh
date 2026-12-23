#!/bin/sh
set -x
DEPLOY_TOKEN=pe111-tok-Zq81Vx
export DEPLOY_TOKEN
echo "calling the api with $DEPLOY_TOKEN"
env | grep DEPLOY_TOKEN
test -f /tmp/pe111-deployed || exit 1
exit 0
