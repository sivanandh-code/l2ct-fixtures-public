#!/bin/sh
trap 'echo bye' EXIT INT TERM
exit 1
