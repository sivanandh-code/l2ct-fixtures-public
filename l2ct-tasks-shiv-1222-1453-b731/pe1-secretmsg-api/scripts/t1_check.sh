#!/bin/sh
# PE1.14: a check that traces its commands and dumps its environment, then fails
set -x
API_TOKEN=pe1-secret-7f3k9q
export API_TOKEN
echo "calling the API with $API_TOKEN"
env
echo "DB_PASSWORD=pe1-secret-db" >&2
exit 1
