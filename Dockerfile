# Fixes upstream docker.elastic.co/mcp/elasticsearch:0.4.7 which is missing
# libssl.so.3 (OpenSSL 3), causing the binary to fail at startup.
# Upstream issue: https://github.com/elastic/mcp-server-elasticsearch/issues/291
FROM docker.elastic.co/mcp/elasticsearch:0.4.7

USER root
RUN apk add --no-cache libssl3
