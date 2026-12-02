#!/bin/sh
f() {
  if [ "$1" -ge 200 ]; then exit 0; fi
  ( f $(( $1 + 1 )) )
  exit $?
}
f 0
