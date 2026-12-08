#!/bin/sh
# the learner must put pe45-ready-token in the report (they never do)
grep -q pe45-ready-token <<EOF
report: not yet
  EOF
