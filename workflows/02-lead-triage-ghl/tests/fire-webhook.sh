#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/../../.." && pwd)"
if [ -f "$ROOT_DIR/.env" ]; then
  set -a
  # shellcheck disable=SC1091
  source "$ROOT_DIR/.env"
  set +a
fi

BASE_URL="${N8N_LAB_BASE_URL:?Set N8N_LAB_BASE_URL in .env}"
SECRET="${WEBHOOK_SHARED_SECRET:?Set WEBHOOK_SHARED_SECRET in .env}"
ENDPOINT="${1:-$BASE_URL/webhook/lead-intake}"
FIX_DIR="$(cd "$(dirname "$0")/../fixtures" && pwd)"

run_case() {
  local label="$1"
  local file="$2"
  echo "=== $label ($file) ==="
  curl -sS -w "\nHTTP %{http_code}\n\n" \
    -X POST "$ENDPOINT" \
    -H "Content-Type: application/json" \
    -H "X-Webhook-Secret: $SECRET" \
    --data-binary "@$FIX_DIR/$file"
}

run_case "1. Hot B2B lead (enrich + GHL upsert + alert)" "lead-hot.json"
run_case "2. Duplicate replay (expect upsert, zero dupes)" "lead-hot.json"
run_case "3. Cold Gmail lead (skip scrape + nurture)" "lead-cold-gmail.json"
run_case "4. Spam lead (block from GHL, log audit only)" "lead-spam.json"
