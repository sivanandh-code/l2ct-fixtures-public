#!/bin/sh
# MD-R02 control: the enabled module's container resolves by its network alias
if getent hosts md-web; then echo 'MD-R02 control: md-web resolves'; exit 0; fi
echo 'MD-R02 control: md-web does not resolve'
exit 1
