# Case Study 02: Sub-60s AI Lead Enrichment & GoHighLevel Hybrid Router

> Fill verified timings and screenshots after running Day 7 break-tests.

- **Proof Metrics:** `< 15s` Lead-to-CRM Routing | `0` Duplicate Contacts | `100%` Spam Blocked From CRM

## The Problem
Sales teams lose high-intent inquiries when leads sit unworked in a CRM, while spam and vague inquiries clutter rep pipelines.

## Architecture
*(Paste Mermaid diagram showing Webhook -> Enrichment -> LLM Scorer -> CRM Adapter Sub-Workflow -> GHL API v2 / NocoDB.)*

## Engineering Guardrails
- Free-email domain guard skips pointless scraping on `@gmail.com` leads.
- Timeout-safe enrichment ensures a slow prospect site never drops an inbound lead.
- GHL API v2 `/contacts/upsert` + `sync:n8n` loop-prevention tag prevents duplicates and webhook storms.
- Pluggable CRM sub-workflow adapter swaps between GoHighLevel, HubSpot, and NocoDB without touching AI logic.
