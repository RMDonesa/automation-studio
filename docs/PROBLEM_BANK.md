# Real-World Client Problem Bank (10 Worked Solutions Across All Major Platforms)

Pick **one case at a time** at your own pace. Every case below includes a complete **`WORKED_SOLUTION.md`** covering:
- **Multi-platform cost & pros/cons matrix** (so you can answer client budget questions confidently!)
- **Exact step-by-step UI breakdown** (*what each node/module does simply*, *exact settings*, and *other client use cases* where you'll reuse it)
- **Side-by-side comparison across alternative tools** (n8n, Make, Zapier, GoHighLevel, Power Automate, ManyChat, Activepieces, Gumloop, Voiceflow, Retell AI / Vapi, & native CRM automations)
- **Clean, portable client handover checklist**

> **Start with [PLATFORM_PLAYBOOK.md](PLATFORM_PLAYBOOK.md)** to learn the 5 billing mechanisms (per-task vs per-credit vs per-execution vs self-hosted vs flat/minute) before quoting any client.

---

## Master Case Index (`workflows/01` – `10`)

| # | Case & Worked Solution | Primary Tool | Alternatives Compared Inside | Core Mechanism Learned |
| :--- | :--- | :--- | :--- | :--- |
| **01** | [Receipt & Invoice OCR + Approval Gate](../workflows/01-receipt-ocr-approval/WORKED_SOLUTION.md) | **n8n** + AI | Make, Zapier, Power Automate | Binary/PDF OCR, strict JSON, dedupe hash, deterministic math, HITL Telegram |
| **02** | [AI Email Triage & Draft Copilot](../workflows/02-email-triage-copilot/WORKED_SOLUTION.md) | **n8n** + Gmail | Make, Zapier, Power Automate | Zero-token pre-filter, Text Classifier, threaded Gmail Drafts, Sub-Workflow chaining |
| **03** | [Omnichannel RAG Support & Booking Bot](../workflows/03-rag-support-bot/WORKED_SOLUTION.md) | **n8n** + Qdrant | Voiceflow/Botpress, GHL Conversation AI | Vector DB ingestion & cleanup, AI Agent Tools, Postgres memory, `human_takeover` kill-switch |
| **04** | [Multi-Item Order Processor & Inventory Sync](../workflows/04-order-sync-loops/WORKED_SOLUTION.md) | **Make.com** | n8n, Zapier, Activepieces, Shopify Flow | Webhooks, Data Store dedupe, **Iterator → Text Aggregator**, `Break` error auto-retry, loop cost math |
| **05** | [AI Content Repurposing Pipeline](../workflows/05-content-repurposing/WORKED_SOLUTION.md) | **Make.com** | Gumloop, n8n, Zapier, Airtable Native | Two-stage prompting (Brief → Brand Voice), parallel Routers, human approval tracker |
| **06** | [Local Business Speed-to-Lead & Reviews](../workflows/06-ghl-speed-to-lead-snapshot/WORKED_SOLUTION.md) | **GoHighLevel** | HubSpot+Calendly+Zapier+Twilio, n8n stack | Portable **Snapshots & Custom Values**, Missed-Call Text-Back, `Stop on Response`, Review Requests |
| **07** | [AI Lead Enrichment, Scoring & CRM Router](../workflows/07-lead-triage-ghl-hybrid/WORKED_SOLUTION.md) | **GHL + n8n** | GHL+Make, HubSpot+Zapier, Activepieces | Free website scraping (5s timeout, skip `@gmail`), GHL API v2 `/contacts/upsert`, `sync:n8n` loop guard |
| **08** | [Cold Lead Reactivation & AI SMS/Voice Setter](../workflows/08-ghl-reactivation-voice/WORKED_SOLUTION.md) | **GHL + n8n** | Retell AI / Vapi, GHL Native Voice AI, Make | Throttled batching (20/day), quiet hours, mandatory deterministic `STOP`/DND guard, Voice AI webhooks |
| **09** | ["Zapier Cost-Killer" Migration & Error Monitor](../workflows/09-zapier-cost-killer-monitor/WORKED_SOLUTION.md) | **Zapier → n8n / Make** | Make, n8n Cloud/Self-Hosted, Activepieces | Zap-to-Make/n8n mapping, 48h shadow cutover, ROI savings math, Global Error Trigger + incident log |
| **10** | [IG / FB Comment-to-DM Lead Funnel + CRM](../workflows/10-social-dm-lead-funnel/WORKED_SOLUTION.md) | **ManyChat + n8n/Make** | GHL Native Social DM, Raw Meta API | Comment-to-DM triggers, Meta 24h window rule, ManyChat External Request → CRM upsert & closer alert |
