#!/bin/sh
echo 'no outbound connectivity to storage.googleapis.com:443 after 2m3s: connect storage.googleapis.com:443: dial tcp 173.194.64.207:443: i/o timeout'
echo '  no outbound connectivity to storage.googleapis.com:443' >&2
exit 1
