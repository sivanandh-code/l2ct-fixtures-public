#!/bin/sh
API_TOKEN='pe1-tok-9f8e7d6c'
export API_TOKEN
set -x
header="Authorization: Bearer $API_TOKEN"
env
test -f /root/pe1-learner-result
