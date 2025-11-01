#!/bin/sh
set -e
: "${POSTGRES_DB:=app}"
: "${POSTGRES_USER:=app}"
: "${POSTGRES_PASSWORD:=app}"
: "${PGDATA:=/var/lib/postgresql/data}"

if [ ! -s "$PGDATA/PG_VERSION" ]; then
  echo "Initializing database..."
  su-exec postgres initdb -D "$PGDATA"
  echo "host all all all md5" >> "$PGDATA/pg_hba.conf"
  su-exec postgres pg_ctl -D "$PGDATA" -o "-c listen_addresses='*'" -w start
  su-exec postgres psql --username postgres --dbname postgres <<-EOSQL
     CREATE USER "$POSTGRES_USER" WITH ENCRYPTED PASSWORD '$POSTGRES_PASSWORD';
     CREATE DATABASE "$POSTGRES_DB" OWNER "$POSTGRES_USER";
EOSQL
  for f in /docker-entrypoint-initdb.d/*.sql; do
    [ -f "$f" ] && echo "Running $f" && su-exec postgres psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" -f "$f";
  done
  su-exec postgres pg_ctl -D "$PGDATA" -m fast -w stop
fi

exec su-exec postgres postgres -D "$PGDATA" -c listen_addresses='*'
