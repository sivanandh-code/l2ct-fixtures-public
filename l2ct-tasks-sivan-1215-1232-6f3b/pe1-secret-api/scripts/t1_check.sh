#!/bin/sh
export PE1_TOKEN=pe1-fake-secret-4711
env
echo "token is $PE1_TOKEN" >&2
exit 1
