#!/bin/bash
items=(one two three)
[[ ${#items[@]} -eq 3 ]] || exit 1
exit 0
