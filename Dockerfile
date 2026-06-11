# Download nginx-prometheus-exporter
FROM alpine:3.23 AS exporter-download
SHELL ["/bin/ash", "-o", "pipefail", "-c"]

ARG EXPORTER_VERSION=1.5.1
RUN wget -qO- https://github.com/nginxinc/nginx-prometheus-exporter/releases/download/v${EXPORTER_VERSION}/nginx-prometheus-exporter_${EXPORTER_VERSION}_linux_amd64.tar.gz \
    | tar xzf - -C /tmp \
    && chmod +x /tmp/nginx-prometheus-exporter

# Final stage
FROM nginx:1.30-alpine

COPY --from=exporter-download /tmp/nginx-prometheus-exporter /usr/local/bin/
COPY nginx.conf /etc/nginx/nginx.conf
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 8080 9113
CMD ["/start.sh"]
