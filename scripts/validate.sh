
#!/bin/bash
set -e

for i in {1..30}; do
    if curl -fsS http://127.0.0.1:8082/healthcheck; then
        echo "Web service is healthy"
        exit 0
    fi

    sleep 2
done

echo "Web service health check failed"
cat /var/log/g30-web.log || true
exit 1
