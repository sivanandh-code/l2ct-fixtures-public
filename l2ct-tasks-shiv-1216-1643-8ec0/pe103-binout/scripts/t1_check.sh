#!/bin/sh
echo "pe103 dump follows"
printf 'bad:\377\376\300\200:nul:\000\000:end\n'
printf 'err:\377\000\n' >&2
exit 1
