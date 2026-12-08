#!/bin/bash
arr=(alpha beta gamma)
if [[ ${#arr[@]} -eq 3 && -d / ]]; then
  exit 0
fi
exit 1
