#!/bin/sh
# what curl answers when nothing listens on the port
echo 'curl: (7) Failed to connect to 127.0.0.1 port 8080'
exit 7
