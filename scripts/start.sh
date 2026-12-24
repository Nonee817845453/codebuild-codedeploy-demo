
#!/bin/bash
set -e

cd /opt/g30-web

nohup ./server > /var/log/g30-web.log 2>&1 < /dev/null &

echo $! > /run/g30-web.pid
