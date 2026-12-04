# Real-World Client Problem Bank (Self-Paced Portfolio Workshops)

Pick **one case at a time** at your own pace. Every case is modeled on a real paid freelance/agency job, teaches specific UI building blocks, and produces a **portable client handover package** (credential-free n8n JSON / Make Blueprint / GHL Snapshot checklist + 1-page Handover & ROI Summary).

> **How we work on each case (UI-First, Back-and-Forth):**
> 1. You pick a case below (and which app you want to build it in).
> 2. Tell Claude / Antigravity how *you* think you'd puzzle it together (even a rough 3-line guess).
> 3. AI critiques/refines the architecture and gives you the **exact node-by-node UI build guide + why each step exists**.
> 4. **You build it in the UI**, test edge cases, paste any error/screenshot back to debug together, and export the clean portfolio asset.

---

## Track A — n8n Core & AI Mastery (Start Here on Your Unraid NAS)

### Case 01: AI Email Receipt & Invoice Extractor with Approval Gate
- **Client Brief:** *"Our ops team wastes 6 hours/week opening emailed PDF invoices and phone photos of receipts, typing totals into a tracker, and chasing manager sign-off for purchases over \$200. Automate extraction, catch duplicates/bad math, auto-log small approved vendors, and send big/unknown ones to Telegram/Slack for 1-click approval."*
- **Primary App:** **n8n** (`ai-n8n` on Unraid) + Vision/LLM + NocoDB/Google Sheets + Telegram
- **Cross-App Drill:** Rebuild a streamlined version in **Make.com** (Google Sheets + Slack) to compare binary handling & ops cost.
- **UI Features You'll Master:** Webhook & Gmail Triggers, Binary/Attachments, AI Structured Output (strict JSON), IF/Switch routing, SHA-256 deduplication, Telegram inline approval callbacks, Error Trigger.
- **Starter Spec & Fixtures:** `workflows/01-receipt-ocr-approval/SPEC.md`

### Case 02: AI Support & Executive Email Triage Copilot (Draft-First)
- **Client Brief:** *"My inbox gets 80+ mixed emails a day — urgent client bugs, sales leads, billing receipts, and spam. Auto-label everything, ignore newsletters at zero AI cost, draft context-aware replies inside Gmail (never auto-send!), route receipts to our accounting workflow, and send me an 8 AM daily summary."*
- **Primary App:** **n8n** + Gmail + LLM Classifier + Telegram/Slack
- **Cross-App Drill:** **Make.com** Gmail Watch + Router + Create Draft.
- **UI Features You'll Master:** Gmail filters, zero-token pre-filtering, LLM classification, creating threaded Gmail **Drafts** (`threadId`), calling a **Sub-Workflow** (chaining straight into Case 01!), Schedule Trigger digest.
- **Starter Spec:** `workflows/04-email-triage-copilot/SPEC.md`

### Case 03: Omnichannel RAG AI Support & Booking Bot with Human Handover
- **Client Brief:** *"We want a 24/7 AI chat assistant trained ONLY on our PDFs/FAQs that can answer questions and book calendar calls — but it must never invent pricing, and if a customer gets angry or asks for a refund, it must immediately hand off to a human and stay completely silent."*
- **Primary App:** **n8n** (AI Agent + Qdrant on Unraid + Postgres Memory + Chatwoot/Telegram + Calendar)
- **Hybrid Option:** Wire into **GoHighLevel Conversations** for agency clients.
- **UI Features You'll Master:** Vector Store ingestion & stale-doc cleanup, AI Agent node, Tools (KB Search, Calendar, Escalate), Memory keyed by `conversation_id`, `human_takeover` kill-switch.
- **Starter Spec:** `workflows/03-rag-support-bot/SPEC.md`

---

## Track B — Make.com Visual Middleware & SMB Ops (Free Account)

### Case 04: Multi-Item E-Commerce / Form Order Processor & Inventory Sync
- **Client Brief:** *"When a new order arrives via webhook (with 3–15 line items), split each item, check/update stock in Airtable/Sheets, generate a clean consolidated packing summary for Slack, and retry gracefully if the spreadsheet API rate-limits."*
- **Primary App:** **Make.com** (Free tier — 1,000 ops/mo)
- **Cross-App Drill:** Compare against **n8n** `Split Out` + `Aggregate` nodes (see why Make ops multiply on loops!).
- **UI Features You'll Master:** Custom Webhooks, Routers, Filters, **Iterators**, **Array/Text Aggregators**, Data Stores (dedupe), Error Directives (`Break` / `Resume` / `Ignore`).

### Case 05: AI Content Repurposing Pipeline (1 Source → Multi-Channel Kit)
- **Client Brief:** *"Whenever I drop a YouTube transcript or blog draft into a Google Drive folder (or Notion row), automatically generate a LinkedIn post, X thread, and short email newsletter in our brand voice, save them for review in a tracker, and ping me when ready."*
- **Primary App:** **Make.com** + OpenAI/Claude + Google Drive / Google Sheets (or Notion)
- **Cross-App Drill:** **n8n** parallel branches + Merge.
- **UI Features You'll Master:** File watchers, parallel Router branches, structured prompt chaining, status-driven review trackers.

---

## Track C — GoHighLevel (GHL) Agency & Local Business CRM (Free Dev Sandbox / Trial)

### Case 06: Local Business "Speed-to-Lead & Missed-Call Text-Back" Snapshot
- **Client Brief:** *"We run a dental clinic / home-services business. When someone submits a web form or misses a call, text them back within 30 seconds, move them through a clean sales pipeline, remind them before booked appointments, and auto-request a Google Review 2 hours after completion."*
- **Primary App:** **Pure GoHighLevel** (Dev Sandbox or 14-day trial)
- **UI Features You'll Master:** Pipelines & Opportunities, Custom Fields, **Custom Values** (making Snapshots portable across clients!), Forms, Calendars, native GHL Workflows (Triggers, Wait steps, If/Else, SMS/Email, Review Requests).

### Case 07: AI Lead Qualification, Enrichment & CRM Router (The Flagship Hybrid)
- **Client Brief:** *"Leads from our website and Meta Ads have huge variance — some are \$5k enterprise buyers, others are spam or tire-kickers. Research the lead's company automatically, score them Hot/Warm/Cold with AI, block spam from our CRM, upsert real leads into GoHighLevel with custom fields and pipeline stage, and alert sales in under 60 seconds."*
- **Primary App:** **GoHighLevel + n8n + AI** (Hybrid!)
- **Cross-App Option:** **GoHighLevel + Make.com + AI** (for cloud-only clients).
- **UI Features You'll Master:** GHL Outbound Webhooks, GHL API v2 (`/contacts/upsert`, `Version` header, PIT auth), infinite-loop prevention tags (`sync:n8n`), safe website scraping (skipping `@gmail.com`), CRM-agnostic sub-workflow adapters.
- **Starter Spec & Fixtures:** `workflows/02-lead-triage-ghl/SPEC.md`

---

## Track D — High-Ticket Retainer & Migration Offers (Hybrid / All Apps)

### Case 08: Cold Lead Database Reactivation & AI Appointment Setter
- **Client Brief:** *"We have 1,500 old leads sitting dead in GoHighLevel. Slowly re-engage 20/day during business hours with personalized check-ins, let AI handle replies and book calendar slots, and immediately enable Do-Not-Disturb if anyone replies STOP."*
- **Primary App:** **GoHighLevel + n8n + AI** (+ optional free-credit **Retell AI / Vapi** voice webhook)
- **UI Features You'll Master:** Throttled batching, timezone quiet-hours guards, two-way GHL conversation webhooks, mandatory DND/opt-out compliance.
- **Starter Spec:** `workflows/05-ghl-reactivation-voice/SPEC.md`

### Case 09: The "Zapier Cost-Killer" Migration & Global Error Monitor
- **Client Brief:** *"We pay \$350/month on Zapier for an 8-step order workflow with a 10-item loop, and it silently fails when APIs time out. Migrate it to Make or self-hosted n8n, prove the monthly savings, and add instant failure alerts with an incident log."*
- **Primary App:** **Zapier (audit) → Make.com & n8n (migration)**
- **UI Features You'll Master:** Auditing Zap tasks vs Make ops vs n8n executions, adding idempotency & retries during migration, global n8n Error Trigger → Telegram + NocoDB incident tracker.
- **Starter Spec:** `workflows/06-zapier-migration-monitor/SPEC.md`

---

## Sandbox Accounts Needed (Only Create When You Reach That Track)
| Track | Account Needed | Cost |
| :--- | :--- | :--- |
| **Track A (n8n)** | Already live on your Unraid NAS (`http://10.0.100.5:15678`) + test Gmail + Telegram Bot (`@BotFather`) + Gemini/OpenAI API key | \$0 (~\$2–\$5 LLM credit) |
| **Track B (Make)** | Free Make.com account (no card needed, 1,000 ops/mo) | \$0 |
| **Track C (GHL)** | Free GHL Marketplace Developer Sandbox (`developers.gohighlevel.com` → Testing → Create App Test Account) or timed 14-day trial | \$0 |
| **Track D (Zapier)** | Free Zapier account (100 tasks/mo) for migration audit only | \$0 |
