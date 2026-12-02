#!/bin/sh
docker rm -f pg-csv >/dev/null 2>&1 || true
docker run -d --name pg-csv --restart unless-stopped \
  -e POSTGRES_DB=baocao -e POSTGRES_USER=baocao -e POSTGRES_PASSWORD=csv2026 \
  -p 5435:5432 \
  -v pgdata-csv:/var/lib/postgresql/data \
  postgres:15-alpine
