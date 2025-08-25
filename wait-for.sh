#!/bin/sh

# Usage: wait-for.sh host port -- command to run

HOST="$1"
PORT="$2"
shift 2

echo "Waiting for PostgreSQL at $HOST:$PORT..."

until pg_isready -h "$HOST" -p "$PORT" > /dev/null 2>&1; do
  echo "Postgres is unavailable - sleeping"
  sleep 1
done

echo "Postgres is up - executing command"

exec "$@"