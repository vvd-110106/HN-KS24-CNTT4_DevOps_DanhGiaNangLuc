#!/bin/sh
docker rm -f nginx-tinh >/dev/null 2>&1 || true
docker run -d --name nginx-tinh --restart always \
  -p 8083:80 \
  -v "$PWD/intern/site:/usr/share/nginx/html:ro" \
  nginx:1.26-alpine
