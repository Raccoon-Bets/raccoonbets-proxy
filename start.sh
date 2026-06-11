#!/bin/sh
set -e

/usr/local/bin/nginx-prometheus-exporter \
    --nginx.scrape-uri=http://127.0.0.1:8081/stub_status \
    --web.listen-address=:9113 \
    --web.telemetry-path=/metrics &

exec /usr/sbin/nginx -g 'daemon off;'
