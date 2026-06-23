#!/bin/sh
set -e

# Wait for PostgreSQL to be reachable before starting the app.
if [ -n "$POSTGRES_HOST" ]; then
  echo "Waiting for database at ${POSTGRES_HOST}:${POSTGRES_PORT:-5432}..."
  until python -c "import socket,os,sys; s=socket.socket(); s.settimeout(2); \
sys.exit(0) if s.connect_ex((os.environ['POSTGRES_HOST'], int(os.environ.get('POSTGRES_PORT','5432')))) == 0 else sys.exit(1)" 2>/dev/null; do
    echo "Database not ready yet - retrying in 2s..."
    sleep 2
  done
  echo "Database is up."
fi

exec "$@"
