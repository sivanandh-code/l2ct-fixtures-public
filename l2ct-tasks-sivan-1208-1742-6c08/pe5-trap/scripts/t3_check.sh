#!/bin/sh
trap 'echo bye' EXIT INT TERM HUP
true
