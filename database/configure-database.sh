#!/usr/bin/env bash
cd "$(dirname "$0")"

PASSWORD=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 32)

sudo -u postgres psql -v ON_ERROR_STOP=1 <<EOF
DROP DATABASE IF EXISTS fallingfruit_db;
DROP USER IF EXISTS fallingfruit;
CREATE USER fallingfruit WITH PASSWORD '$PASSWORD';
CREATE DATABASE fallingfruit_db OWNER fallingfruit;
CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS intarray;
EOF

echo "DATABASE_URL=postgres://fallingfruit:$PASSWORD@localhost:5432/fallingfruit_db?sslmode=disable" > .env
echo "DBMATE_MIGRATIONS_DIR=./migrations" >> .env

dbmate up
