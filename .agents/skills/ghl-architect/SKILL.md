---
name: ghl-architect
description: Design, build, and debug GoHighLevel (GHL) API v2 integrations, Private Integration Token (PIT) auth, outbound webhooks, pipelines, custom fields, snapshots, and GHL <-> n8n hybrid workflows without infinite webhook loops or duplicate contacts. Use for any GHL task.
---

# GoHighLevel (GHL) Architect

## Core Rules
1. **API v2 Only:** API v1 is deprecated. Base URL is `https://services.leadconnectorhq.com`.
2. **Required Headers on Every Request:**
   - `Authorization: Bearer <PIT_OR_OAUTH_TOKEN>` (read from `.env` as `GHL_PIT_TOKEN` — never hardcode).
   - `Version: 2021-07-28` (or the endpoint-specific version required by GHL docs).
   - `Accept: application/json` and `Content-Type: application/json`.
3. **Auth Choice:**
   - Single sub-account / client automation -> **Private Integration Token (PIT)** scoped to minimum required permissions (`contacts.readonly`, `contacts.write`, `opportunities.write`, `conversations.write`, `calendars.readonly`).
   - Multi-agency public/marketplace app -> **OAuth 2.0** with token refresh handling.
4. **Upsert, Never Blind-Create:** Always use `/contacts/upsert` (matching on email/phone + `locationId`) to prevent duplicate contacts on webhook retries.

## Hybrid Architecture Split (GHL vs n8n)
- **Keep native in GHL:** Simple wait timers, SMS/email drip steps, pipeline stage notifications, missed-call text-back, review requests, and calendar reminders.
- **Offload to n8n:** External API enrichment, LLM scoring/classification, Vision/OCR, RAG knowledge lookups, multi-CRM syncing, deduplication against external DBs, and complex error handling.

## Mandatory Loop Prevention
When n8n updates a GHL contact that also has a GHL "Contact Changed" outbound webhook:
1. Tag or set a custom field (e.g., `sync_source = n8n` or tag `ai-processed`).
2. Add a GHL Workflow Filter / n8n IF guard to **exit immediately** if the event originated from n8n or the contact already has the processed hash/tag.

## Compliance & Messaging Safety
- Any automated SMS/outreach workflow **must** check and enforce:
  1. Immediate DND / opt-out handling on keywords (`STOP`, `UNSUBSCRIBE`, `CANCEL`, `WRONG NUMBER`).
  2. Quiet hours in the contact's local timezone (e.g., 09:00–19:00 only).
  3. Batch throttling (avoid sudden spikes that trigger carrier A2P 10DLC filtering).

## Snapshot Conventions (For Reusable Client Delivery)
- Prefix all custom fields (`ai_lead_score`, `ai_summary`, `ai_last_run`) and tags (`ai:hot`, `ai:warm`, `ai:cold`, `ai:human-takeover`).
- Store webhook URLs in GHL **Custom Values** (`{{ custom_values.n8n_lead_webhook }}`) so deploying a Snapshot to a new client sub-account requires editing ONE custom value instead of every workflow.
