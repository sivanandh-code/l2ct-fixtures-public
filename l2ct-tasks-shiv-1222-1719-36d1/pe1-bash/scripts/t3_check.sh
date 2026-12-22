#!/bin/bash
items=(alpha beta gamma)
[[ ${#items[@]} -eq 3 ]] || exit 1
source /etc/os-release
[[ -n "$VERSION_ID" ]] || exit 1
exit 0
