# Workshop 02 — Sub-60s AI Lead Intake, Enrichment & GHL Hybrid Router

- **Sprint Target:** Days 5–7
- **Skills to Read First:** `using-n8n-mcp-skills`, `.agents/skills/ghl-architect/SKILL.md`

## 1. Business Outcome & ROI
Cut inbound lead response time from hours to under 60 seconds, enrich company context automatically, filter spam/low-fit inquiries, and route hot deals into GoHighLevel pipelines with zero duplicate contacts.

## 2. Data Contract
### Inbound Trigger
`POST /webhook/lead-intake` with header `X-Webhook-Secret: $WEBHOOK_SHARED_SECRET`.

### Strict LLM Scoring Schema
```json
{
  "score": 0,
  "tier": "Hot | Warm | Cold | Spam",
  "company_summary": "string",
  "detected_pain_point": "string",
  "suggested_first_reply": "string",
  "red_flags": ["string"]
}
```

## 3. Architecture & Guardrails
1. **Validation & Spam Pre-Check:** Reject missing email/name (`400`); flag disposable/gibberish payloads without wasting enrichment calls.
2. **Domain Enrichment (Safe Guard):** Extract domain from email. **Skip website scrape** for free providers (`gmail.com`, `yahoo.com`, `outlook.com`, `icloud.com`). Set HTTP timeout to 5s with `onError: continueRegularOutput` so unreachable sites never drop a lead.
3. **LLM Scoring:** Combine form text + scraped homepage summary -> strict JSON output.
4. **CRM-Agnostic Sub-Workflow Adapter (`Execute Workflow`):**
   - **Adapter A (Primary — GoHighLevel API v2):** `POST /contacts/upsert` with `Authorization: Bearer $GHL_PIT_TOKEN` and `Version: 2021-07-28`; set custom fields (`ai_lead_score`, `ai_summary`), tags (`ai:<tier>`, `sync:n8n` loop guard), and create/update Opportunity in the matching pipeline stage.
   - **Adapter B (Secondary — NocoDB):** Same payload written to NocoDB `leads` table so the core brain works with *any* client CRM.
5. **Instant Speed-to-Lead Action:** If `tier == "Hot"` -> send priority Telegram/Slack alert with score, summary, and 1-click claim/GHL link + trigger GHL instant SMS/Email workflow. If `tier == "Spam"` -> log to NocoDB audit table only (do NOT pollute GHL!).

## 4. Break-Tests (Must All Pass)
1. `fixtures/lead-hot.json` -> Enriched, scored `Hot`, upserted to GHL Sandbox + Telegram priority alert.
2. Replay `fixtures/lead-hot.json` -> Upserted cleanly (`0` duplicate contacts in GHL).
3. `fixtures/lead-cold-gmail.json` -> Skips website scrape cleanly, scored `Warm`/`Cold`, routed to nurture tag.
4. `fixtures/lead-spam.json` -> Scored `Spam`, logged to NocoDB only, blocked from GHL.
