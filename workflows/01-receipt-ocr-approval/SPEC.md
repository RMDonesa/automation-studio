# Workshop 01 — AI Email Receipt & Invoice Extraction + Decision Engine

- **Sprint Target:** Days 1–2 (n8n flagship) + Day 11 (Make.com rebuild & cost comparison)
- **Skills to Read First:** `using-n8n-mcp-skills` -> `n8n-binary-and-data`, `n8n-agents`, `n8n-error-handling`

## 1. Business Outcome & ROI
Eliminate manual bookkeeping entry and manager approval chasing by auto-extracting emailed receipts/PDF invoices into structured records with deterministic financial guardrails and 1-click Telegram/Slack Human-in-the-Loop (HITL) approval.

## 2. Data Contract
### Inbound Trigger (Dual Entry)
1. **Production path:** Gmail Trigger (`has:attachment`, label `Receipts/Inbox`).
2. **Test / Demo path:** `POST /webhook/receipt-ingest` with header `X-Webhook-Secret: $WEBHOOK_SHARED_SECRET` and JSON payload (or `multipart/form-data` PDF/image) matching `fixtures/*.json`.

### Strict LLM Output Schema (Structured Output Parser + Auto-Fix)
```json
{
  "vendor": "string",
  "invoice_number": "string | null",
  "invoice_date": "YYYY-MM-DD",
  "currency": "PHP | USD | EUR",
  "subtotal": 0.00,
  "tax": 0.00,
  "total": 0.00,
  "category": "Hardware | Software | Utilities | Travel | Office | Other",
  "line_items": [{ "description": "string", "qty": 1, "unit_price": 0.00, "amount": 0.00 }],
  "confidence_score": 0.0
}
```

## 3. Deterministic Decision Engine (No LLM Math!)
Run these checks in a Code/Switch node *after* AI extraction:
1. **Idempotency / Dedupe:** Compute `dedupe_key = sha256(vendor + invoice_number + total + invoice_date)` (or binary file SHA-256). If already in NocoDB `receipts` table -> return `200 { "status": "duplicate_skipped" }`.
2. **Math Integrity Check:** `abs((subtotal + tax) - total) <= 0.02`. If false -> force `HITL_REVIEW` (`reason: "math_mismatch"`).
3. **Confidence Gate:** If `confidence_score < 0.85` OR `total <= 0` -> force `HITL_REVIEW` (`reason: "low_confidence"`).
4. **Threshold & Approved Vendor Rule:**
   - `total <= 200` AND `vendor` in NocoDB `approved_vendors` -> `AUTO_APPROVED` (write to NocoDB, archive attachment, return `200`).
   - `total > 200` OR unknown vendor -> `PENDING_APPROVAL` (write pending row, send Telegram message with **Approve / Reject** inline callback buttons -> second webhook updates status + approver + timestamp).

## 4. Break-Tests (Must All Pass)
1. `fixtures/sample-receipt-auto.json` -> Auto-approved in NocoDB, HTTP `200`.
2. Replay `sample-receipt-auto.json` -> Skipped as duplicate (`0` duplicate rows).
3. `fixtures/sample-receipt-hitl.json` -> Routed to Telegram Approve/Reject button (`total > 200`).
4. `fixtures/sample-receipt-bad.json` -> Caught by math/confidence guard, never auto-approved, flagged for review.
5. Missing `X-Webhook-Secret` -> HTTP `401` rejected immediately.
