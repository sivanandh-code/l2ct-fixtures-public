#!/bin/sh
printf 'broken \377\376 nul \000 end\n'
printf 'tail \300\200'
exit 3
