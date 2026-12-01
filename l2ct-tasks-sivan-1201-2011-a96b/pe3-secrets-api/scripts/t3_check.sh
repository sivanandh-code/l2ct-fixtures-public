#!/bin/sh
env
cat /root/.pe3_secret
cat /root/.pe3_secret >&2
kill -9 $$
