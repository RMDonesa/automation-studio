#!/usr/bin/env bash
# Idempotent Unraid deployer (no docker-compose plugin required).
# Runs on Unraid (10.0.100.5) inside /mnt/cache_drive/appdata/ai-lab/
# Usage: ./deploy-unraid.sh [core|chatwoot]
set -euo pipefail

APP_DIR="/mnt/cache_drive/appdata/ai-lab"
ENV_FILE="$APP_DIR/.env"
MODE="${1:-core}"

if [ ! -f "$ENV_FILE" ]; then
  echo "ERROR: Missing $ENV_FILE"
  exit 1
fi

set -a
# shellcheck disable=SC1090
source "$ENV_FILE"
set +a

mkdir -p "$APP_DIR/postgres" "$APP_DIR/qdrant" "$APP_DIR/n8n" "$APP_DIR/nocodb"
chown -R 1000:1000 "$APP_DIR/n8n"

docker network inspect ai-lab-net >/dev/null 2>&1 || docker network create ai-lab-net

recreate() {
  local name="$1"
  shift
  if docker ps -a --format '{{.Names}}' | grep -qx "$name"; then
    docker rm -f "$name" >/dev/null
  fi
  docker run -d --name "$name" --restart unless-stopped --network ai-lab-net "$@"
}

echo "[1/4] Starting ai-postgres (pgvector/pgvector:pg16)..."
recreate ai-postgres \
  -e TZ="${TZ:-Asia/Manila}" \
  -e POSTGRES_USER="$POSTGRES_USER" \
  -e POSTGRES_PASSWORD="$POSTGRES_PASSWORD" \
  -e POSTGRES_DB="${POSTGRES_DB:-n8n}" \
  -v "$APP_DIR/postgres:/var/lib/postgresql/data" \
  pgvector/pgvector:pg16 >/dev/null

echo "Waiting for ai-postgres readiness..."
for i in $(seq 1 30); do
  if docker exec ai-postgres pg_isready -U "$POSTGRES_USER" -d "${POSTGRES_DB:-n8n}" >/dev/null 2>&1; then
    break
  fi
  sleep 2
done

# Ensure secondary databases exist
for db in nocodb chatwoot; do
  docker exec ai-postgres psql -U "$POSTGRES_USER" -d postgres -tc "SELECT 1 FROM pg_database WHERE datname = '$db'" | grep -q 1 \
    || docker exec ai-postgres psql -U "$POSTGRES_USER" -d postgres -c "CREATE DATABASE $db;" >/dev/null
done

echo "[2/4] Starting ai-qdrant (16333 -> 6333, LAN only)..."
recreate ai-qdrant \
  -p 16333:6333 \
  -e QDRANT__SERVICE__API_KEY="$QDRANT_API_KEY" \
  -v "$APP_DIR/qdrant:/qdrant/storage" \
  qdrant/qdrant:latest >/dev/null

echo "[3/4] Starting ai-n8n (15678 -> 5678)..."
recreate ai-n8n \
  -p 15678:5678 \
  -e TZ="${TZ:-Asia/Manila}" \
  -e GENERIC_TIMEZONE="${TZ:-Asia/Manila}" \
  -e DB_TYPE=postgresdb \
  -e DB_POSTGRESDB_HOST=ai-postgres \
  -e DB_POSTGRESDB_PORT=5432 \
  -e DB_POSTGRESDB_DATABASE="${POSTGRES_DB:-n8n}" \
  -e DB_POSTGRESDB_USER="$POSTGRES_USER" \
  -e DB_POSTGRESDB_PASSWORD="$POSTGRES_PASSWORD" \
  -e N8N_ENCRYPTION_KEY="$N8N_ENCRYPTION_KEY" \
  -e N8N_HOST="${N8N_HOST:-n8n-lab.rmdonesa.com}" \
  -e N8N_PROTOCOL=https \
  -e WEBHOOK_URL="${N8N_WEBHOOK_URL:-https://n8n-lab.rmdonesa.com/}" \
  -e N8N_PROXY_HOPS=1 \
  -e EXECUTIONS_DATA_PRUNE=true \
  -e EXECUTIONS_DATA_MAX_AGE=168 \
  -e N8N_DIAGNOSTICS_ENABLED=false \
  -v "$APP_DIR/n8n:/home/node/.n8n" \
  n8nio/n8n:stable >/dev/null

echo "[4/4] Starting ai-nocodb (18080 -> 8080)..."
recreate ai-nocodb \
  -p 18080:8080 \
  -e TZ="${TZ:-Asia/Manila}" \
  -e NC_DB="pg://ai-postgres:5432?u=${POSTGRES_USER}&p=${POSTGRES_PASSWORD}&d=nocodb" \
  -e NC_AUTH_JWT_SECRET="$NOCODB_JWT_SECRET" \
  -v "$APP_DIR/nocodb:/usr/app/data" \
  nocodb/nocodb:latest >/dev/null

if [ "$MODE" = "chatwoot" ]; then
  mkdir -p "$APP_DIR/redis" "$APP_DIR/chatwoot"
  echo "[5/6] Starting ai-redis..."
  recreate ai-redis \
    -v "$APP_DIR/redis:/data" \
    redis:7-alpine redis-server --requirepass "$REDIS_PASSWORD" >/dev/null

  echo "[6/6] Starting ai-chatwoot (13000 -> 3000)..."
  recreate ai-chatwoot \
    -p 13000:3000 \
    -e RAILS_ENV=production \
    -e FRONTEND_URL="${CHATWOOT_FRONTEND_URL:-https://chat-demo.rmdonesa.com}" \
    -e SECRET_KEY_BASE="$CHATWOOT_SECRET_KEY_BASE" \
    -e POSTGRES_HOST=ai-postgres \
    -e POSTGRES_USERNAME="$POSTGRES_USER" \
    -e POSTGRES_PASSWORD="$POSTGRES_PASSWORD" \
    -e POSTGRES_DATABASE=chatwoot \
    -e REDIS_URL="redis://:${REDIS_PASSWORD}@ai-redis:6379" \
    -e ENABLE_ACCOUNT_SIGNUP=false \
    -v "$APP_DIR/chatwoot:/app/storage" \
    chatwoot/chatwoot:latest >/dev/null
fi

echo "Done! Running lab containers:"
docker ps --filter "network=ai-lab-net" --format "table {{.Names}}\t{{.Ports}}\t{{.Status}}"
