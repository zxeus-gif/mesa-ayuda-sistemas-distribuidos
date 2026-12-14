#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
docker compose exec -T db sh -ec '
if ! grep -q "^host replication postgres " "$PGDATA/pg_hba.conf"; then
echo "host replication postgres samenet scram-sha-256" >> "$PGDATA/pg_hba.conf"
fi
psql -U postgres -c "select pg_reload_conf()"'
docker compose --profile replica up -d standby
