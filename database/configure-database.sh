#!/usr/bin/env bash
cd "$(dirname "$0")"

PASSWORD=$(tr -dc A-Za-z0-9 </dev/urandom | head -c 32)

sudo -u postgres psql -v ON_ERROR_STOP=1 <<EOF
DROP DATABASE IF EXISTS fallingfruit_db;
DROP USER IF EXISTS fallingfruit;
CREATE USER fallingfruit WITH PASSWORD '$PASSWORD';
CREATE DATABASE fallingfruit_db OWNER fallingfruit;
EOF

sudo -u postgres psql -d fallingfruit_db -v ON_ERROR_STOP=1 <<EOF
CREATE EXTENSION IF NOT EXISTS postgis WITH SCHEMA public;
CREATE EXTENSION IF NOT EXISTS intarray WITH SCHEMA public;
EOF

echo "DATABASE_URL=postgres://fallingfruit:$PASSWORD@localhost:5432/fallingfruit_db?sslmode=disable" > .env
echo "DBMATE_MIGRATIONS_DIR=./migrations" >> .env
echo "DBMATE_NO_DUMP_SCHEMA=1" >> .env

dbmate up

sudo -u postgres psql -d fallingfruit_db -c "\dt"
