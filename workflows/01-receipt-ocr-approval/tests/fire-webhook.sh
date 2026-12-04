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
ENDPOINT="${1:-$BASE_URL/webhook/receipt-ingest}"
FIX_DIR="$(cd "$(dirname "$0")/../fixtures" && pwd)"

run_case() {
  local label="$1"
  local file="$2"
  local header_secret="$3"
  echo "=== $label ($file) ==="
  curl -sS -w "\nHTTP %{http_code}\n\n" \
    -X POST "$ENDPOINT" \
    -H "Content-Type: application/json" \
    -H "X-Webhook-Secret: $header_secret" \
    --data-binary "@$FIX_DIR/$file"
}

run_case "1. Auto-approve happy path" "sample-receipt-auto.json" "$SECRET"
run_case "2. Duplicate replay (expect dedupe skip)" "sample-receipt-auto.json" "$SECRET"
run_case "3. High-value unknown vendor (expect HITL)" "sample-receipt-hitl.json" "$SECRET"
run_case "4. Bad math / low confidence (expect manual flag)" "sample-receipt-bad.json" "$SECRET"
run_case "5. Unauthorized secret (expect 401)" "sample-receipt-auto.json" "wrong-secret"
