# How to Use RM Automation Studio (Complete Operating Guide)

This is your day-by-day operating manual for transitioning into **AI & Business Workflow Automation** (n8n, GoHighLevel, Make.com, Zapier migrations) using **Antigravity (Gemini)** and **Claude Code** together — both for your **14-day build sprint** and for **real client projects**.

---

## 1. Can You Use Antigravity / Claude Code to Build Real Client Automations?

**Yes — 100%.** In fact, using AI agents + MCP + skills is now the fastest, highest-margin way to deliver client automation work. Here is the honest split between what the AI builds and what **you** must know:

| What Antigravity / Claude Code Does For You | What You Must Own (Why You Do the 14-Day Sprint) |
| :--- | :--- |
| Designs node graphs, expressions, JS Code nodes, & strict JSON schemas via `n8n-mcp` and your 19 skills. | **Client discovery & architecture choice:** Knowing *when* to use GHL vs n8n vs Make vs a deterministic rule instead of an LLM. |
| Inspects failed n8n execution logs, diagnoses schema drift, and applies targeted node patches. | **Credentials & security boundaries:** Creating scoped PITs/OAuth apps, locking down Cloudflare Access, never mixing client prod with lab MCP. |
| Writes `curl` test harnesses, mock fixtures, Docker stacks, and interactive portfolio UIs. | **Break-testing & live troubleshooting:** Spotting infinite webhook loops, duplicate records, A2P/SMS opt-out compliance, and explaining ROI on a client call. |
| Packages exported JSONs into `CASE_STUDY.md` and Mermaid diagrams. | **Accountability:** Knowing how every node works well enough to fix it live when a client's API changes. |

**The Golden Rule for Learning Fast:** Never ask AI to "build everything silently and don't explain." Instead, use the **Spec → AI Builds v1 → You Fire Break-Tests → AI Patches → You Read the Diff** loop. You'll learn 5× faster than watching courses while shipping real portfolio assets.

---

## 2. One-Time Setup (Day 1 — ~20 Minutes)

Your Unraid lab containers (`ai-postgres`, `ai-qdrant`, `ai-n8n`, `ai-nocodb`) are already live on `10.0.100.5`. Complete these 5 setup steps once:

### Step A: Expose Lab via Your Existing Cloudflare Tunnel
In **Cloudflare Zero Trust → Networks → Tunnels** (your existing `Unraid-Cloudflared-Tunnel`), add **2 Public Hostnames**:
1. `n8n-lab.rmdonesa.com` → Service: `HTTP`, URL: `10.0.100.5:15678`
2. `db-demo.rmdonesa.com` → Service: `HTTP`, URL: `10.0.100.5:18080`
*(Keep `ai-qdrant` on `16333` LAN-only — never expose it publicly.)*

Then add a **Cloudflare Access Application** for `n8n-lab.rmdonesa.com`:
- Policy 1 (**Allow**): Email OTP for your email (`rmdonesa@gmail.com`) — protects the n8n editor UI.
- Create a second Access Application specifically for paths `n8n-lab.rmdonesa.com/webhook/*` and `n8n-lab.rmdonesa.com/webhook-test/*` with Policy: **Bypass** (Everyone) — so Telegram, GoHighLevel, Gmail, and your `curl` scripts can reach webhooks without hitting the OTP screen.

### Step B: Initialize Owner Logins & Keys
1. Open `https://n8n-lab.rmdonesa.com` → create your owner account → go to **Settings → n8n API** → **Create an API key** (copy it).
2. Open `https://db-demo.rmdonesa.com` → create your owner account → create a Base named `Automation Lab` with tables `receipts`, `approved_vendors`, `leads`, and `incidents`.
3. Create a free test **Telegram Bot** via `@BotFather` (`/newbot`) and get your chat ID via `@userinfobot`.
4. Create a **dedicated test Gmail account** (never run experimental email loops on your main personal inbox).

### Step C: Populate Your Local `.env` (Mac Only — Never Committed)
```bash
cd ~/projects/automation-studio
cp .env.example .env
```
Fill in `N8N_LAB_API_KEY`, `WEBHOOK_SHARED_SECRET` (make up any random string), your LLM API key (`GEMINI_API_KEY` or `OPENAI_API_KEY`), and `TELEGRAM_BOT_TOKEN` + `TELEGRAM_TEST_CHAT_ID`.

### Step D: Connect `n8n-mcp` to Claude Code & Antigravity
In your Mac terminal:
```bash
claude mcp add n8n-mcp \
  -e MCP_MODE=stdio \
  -e N8N_API_KEY="PASTE_YOUR_LAB_API_KEY" \
  -e N8N_BASE_URL="https://n8n-lab.rmdonesa.com" \
  -- npx -y n8n-mcp
```
Test it by opening Claude Code inside `~/projects/automation-studio` and asking:
> `Use using-n8n-mcp-skills to verify my n8n-mcp connection to n8n-lab.rmdonesa.com and list existing workflows.`

### Step E: Know When to Use Claude Code vs Antigravity
- **Claude Code (Opus 5.5):** Best for building/patching n8n workflows via `n8n-mcp`, writing JS Code nodes, debugging failed execution logs, and running `curl` break-tests.
- **Antigravity (Gemini):** Best for architecture planning, API/market research, building interactive web demo pages (`rmdonesa-website`), generating realistic test fixtures/PDFs, and browser-verifying live UIs (Chatwoot, NocoDB, GHL).
- **Switching between them:** Type `/handoff` before switching. Open the other tool in `~/projects/automation-studio` — it reads `HANDOFF.md` + `docs/CODEMAP.md` automatically.

---

## 3. Exact Daily Operating Rhythm (Every Session)

Follow this 5-step loop so you never drift or lose context:

1. **Start session:** Open Claude Code or Antigravity in `~/projects/automation-studio` on a feature branch (`git checkout -b feat/workshop-0X-...`).
2. **Load the right skill + spec** with a short starter prompt (templates below).
3. **Build the smallest working slice first** (e.g., Webhook → Respond 200), test immediately with `curl`, then layer on AI extraction → decision rules → DB write → HITL → Error Trigger.
4. **Intentionally break it:** Fire duplicates, malformed payloads, wrong secrets, and edge cases until every failure mode is handled cleanly.
5. **Export, Document & Handoff:**
   - Export the workflow JSON from n8n into `workflows/<nn>/n8n/` (**verify zero credentials/secrets inside**).
   - Update `CASE_STUDY.md` and check off the task in `docs/SPRINT_14_DAYS.md`.
   - Run `/handoff` and commit your checkpoint.

---

## 4. Day-by-Day 14-Day Sprint Playbook (Exact How-Tos & Prompts)

> **Rule:** Spend 80% of your time building/testing, max 20% looking up docs/videos only when stuck on a specific error.

### Days 1–2: Lab Live + Workshop 1 (AI Receipt OCR & Approval Decision Engine)
- **What you learn:** `n8n-mcp` workflow building, binary/PDF/text extraction, strict LLM JSON schemas, SHA-256 idempotency, deterministic math checks, NocoDB API, Telegram inline HITL buttons.
- **How to run it:**
  1. Complete Section 2 (Cloudflare Tunnel + `n8n-mcp` + `.env`).
  2. Paste this starter prompt into Claude Code inside `~/projects/automation-studio`:
     > `Read HANDOFF.md, docs/CODEMAP.md, and workflows/01-receipt-ocr-approval/SPEC.md. Consult using-n8n-mcp-skills, n8n-binary-and-data, n8n-agents, and n8n-error-handling. Build Workshop 1 on my n8n-lab instance starting with the /webhook/receipt-ingest test path + auth guard + SHA-256 dedupe + LLM structured extraction + deterministic math/threshold router + NocoDB + Telegram Approve/Reject HITL.`
  3. Bind your NocoDB, LLM, and Telegram credentials inside the n8n UI (remember: MCP never stores raw credentials for safety).
  4. Run the test suite from your Mac:
     ```bash
     ./workflows/01-receipt-ocr-approval/tests/fire-webhook.sh
     ```
  5. Once all 5 test cases pass, add the Gmail attachment trigger branch and test with 2 real receipt photos/PDFs sent to your test Gmail.
- **Exit Gate:** All 5 `fire-webhook.sh` cases pass, Telegram Approve button updates the NocoDB row to `APPROVED`, credential-free JSON exported to `workflows/01-receipt-ocr-approval/n8n/`.

### Day 3: Workshop 4 (AI Email Triage & Draft Copilot)
- **What you learn:** Zero-token pre-filtering, LLM email classification, Gmail labels + threaded **Drafts** (`threadId`), chaining sub-workflows (billing emails automatically invoke Workshop 1!).
- **Starter prompt:**
  > `Read workflows/04-email-triage-copilot/SPEC.md and use using-n8n-mcp-skills + n8n-subworkflows. Build the Gmail triage copilot on n8n-lab: deterministic pre-filter -> LLM classifier -> Gmail labeler -> threaded Gmail Draft generator (never auto-send) -> chain Billing_Receipt straight into Workshop 1 -> 08:00 Telegram daily digest.`
- **Exit Gate:** Send 5 test emails (urgent client, support question, sales inquiry, receipt PDF, newsletter spam) → verify labels, threaded drafts created (nothing sent), receipt auto-processed, and spam ignored at 0 tokens.

### Day 4: Workshop 3 (Omnichannel RAG Support & Booking Bot + Human Handover)
- **What you learn:** Vector DB ingestion & stale-vector deletion (Qdrant), AI Agent tool-calling, Postgres chat memory, prompt-injection resistance, and `human_takeover` kill-switch.
- **How to run it:**
  1. Enable Chatwoot on Unraid (`ssh nas "/mnt/cache_drive/appdata/ai-lab/deploy-unraid.sh chatwoot"`) and add `chat-demo.rmdonesa.com` → `10.0.100.5:13000` in Cloudflare Tunnel.
  2. Starter prompt:
     > `Read workflows/03-rag-support-bot/SPEC.md and use using-n8n-mcp-skills + n8n-agents. Build two workflows on n8n-lab: (1) Qdrant doc ingestion with stale-vector cleanup by doc_id, and (2) Chatwoot/Telegram RAG AI Agent with Postgres human_takeover kill-switch, Qdrant search tool, calendar booking tool, and escalate_to_human tool.`
  3. Index 3 fake business FAQ/pricing PDFs into Qdrant, then try to break it (ask an out-of-scope question, attempt prompt injection, ask for a refund/human).
- **Exit Gate:** Bot refuses to invent prices, hands over to human agent and goes completely silent once `human_takeover=true`, and reflects edited FAQ docs after re-ingestion.

### Days 5–7: GoHighLevel (GHL) Sandbox + Workshop 2 (Sub-60s Hybrid Lead Router)
- **What you learn:** GHL Developer Sandbox, API v2 (`Version: 2021-07-28`), Private Integration Tokens (PITs), `/contacts/upsert`, Pipelines/Opportunities, custom fields, loop-prevention tags, and CRM-agnostic sub-workflow adapters.
- **How to run it:**
  1. Go to `developers.gohighlevel.com` → **Testing** → **+ Create App Test Account**.
  2. Inside the sandbox sub-account: create a Pipeline (`AI Sales Pipeline`: New / Hot Qualified / Warm Nurture / Booked), create custom fields (`ai_lead_score`, `ai_summary`), and generate a scoped **Private Integration Token (PIT)** under Settings → Private Integrations. Put `GHL_LOCATION_ID` and `GHL_PIT_TOKEN` in your local `.env` and n8n credentials.
  3. Starter prompt:
     > `Read workflows/02-lead-triage-ghl/SPEC.md, .agents/skills/ghl-architect/SKILL.md, and using-n8n-mcp-skills. Build Workshop 2 on n8n-lab with safe domain enrichment (skip free email domains, 5s timeout), LLM Hot/Warm/Cold/Spam scorer, and a pluggable CRM adapter sub-workflow supporting both GHL API v2 (/contacts/upsert + sync:n8n loop guard) and NocoDB.`
  4. Run the test suite:
     ```bash
     ./workflows/02-lead-triage-ghl/tests/fire-webhook.sh
     ```
- **Exit Gate:** Hot lead hits GHL Sandbox in < 15s with score/summary/opportunity + Telegram alert; replay creates 0 duplicates; Gmail lead skips scraping; spam is blocked from GHL.

### Days 8–10: Workshop 5 (GHL Reactivation, Voice AI & Optional Snapshot)
- **What you learn:** Outbound GHL webhooks → n8n two-way AI conversations, timezone quiet hours, rate-limited batching, mandatory `STOP`/DND opt-out compliance, Voice AI tool webhooks, and GHL Snapshots.
- **Starter prompt:**
  > `Read workflows/05-ghl-reactivation-voice/SPEC.md and .agents/skills/ghl-architect/SKILL.md. Build the batched cold-lead reactivation + two-way GHL inbound webhook AI appointment setter with strict STOP/DND kill-switch, quiet-hours guard, and loop prevention.`
- **Optional Day 9:** Start a timed 14-day GHL Agency trial *only if* you want hands-on practice exporting a reusable GHL Snapshot (pipelines + custom fields + custom values for webhook URLs + missed-call text-back).
- **Optional Day 10:** Wire free dev credits from **Retell AI** or **Vapi** to an n8n calendar-check webhook so you can honestly list Voice AI + GHL in proposals.
- **Update Skill:** Add every real GHL API v2 quirk you hit directly into `.agents/skills/ghl-architect/SKILL.md`.

### Days 11–12: Cross-Platform Make.com + Workshop 6 (Zapier Cost-Killer & Ops Monitor)
- **What you learn:** Make.com visual scenarios (Iterators, Aggregators, Routers, Filters, Break/Resume error directives), quantifying Zapier migration ROI, and global n8n incident monitoring.
- **How to run it:**
  1. Sign up for **Make.com Free** (1,000 ops/mo). Rebuild a streamlined **Workshop 1** (Webhook → OpenAI/Gemini JSON → Router → Google Sheets / Slack) so you know Make's quirks firsthand. Update `.agents/skills/make-architect/SKILL.md`.
  2. Sign up for **Zapier Free** (or 14-day trial). Map out a realistic 8-step order workflow with a 10-item loop, calculate exact monthly cost at 5,000 orders/month across Zapier vs Make vs Self-Hosted n8n, and document it in `workflows/06-zapier-migration-monitor/`.
  3. Build **one global n8n Error Trigger workflow** and attach it in Workflow Settings across Workshops 1–5 so any failure logs to NocoDB `incidents` and pings Telegram with the execution link.
- **Exit Gate:** Deliberately break a node in Workshop 1 → verify Telegram receives the formatted alert within 5 seconds → use Claude Code + `n8n-mcp` to inspect the execution log and patch it.

### Days 13–14: Interactive Portfolio Hub & First Client Offers
- **What you learn:** Packaging engineering work to sell business outcomes (not node counts), matching the proof-first standard of `rmdonesa.com/automation/`.
- **How to run it:**
  1. Use `.agents/skills/portfolio-packager/SKILL.md` in Antigravity to finalize `CASE_STUDY.md` for your top 4 builds (Receipt OCR, GHL Lead Triage, RAG Support Bot, Zapier Cost-Killer).
  2. Open `~/projects/rmdonesa-website` in Antigravity and add an **AI & Business Workflow Automation** page (e.g., `/ai-automation/`) with:
     - Live interactive sandbox demos backed by your Unraid `n8n-lab` + read-only NocoDB view (rate-limited!).
     - Clean Mermaid/SVG system diagrams + ROI math tables + 90-second screen recordings.
  3. Create 3 fixed-price starter offers on Upwork Project Catalog / outreach:
     - **Zapier-to-n8n/Make Cost-Killer Migration** (fixed price + optional monthly infra maintenance retainer).
     - **Sub-60s AI Lead Triage & GoHighLevel Router** (fixed price for agencies/local businesses).
     - **AI Invoice/Receipt Extraction & Approval Pipeline** (fixed price for SMB ops teams).

---

## 5. SOP: How to Run a Real Client Automation Project with Antigravity & Claude Code

When a real client messages you (on Upwork, Reddit, or `rmdonesa.com`), follow this repeatable 6-step workflow:

### Step 1: Spin Up an Isolated Client Repo or Folder
- For a small single-workflow gig: create a private branch/folder under a private client workspace.
- For a retainer or multi-workflow client: run `~/projects/new-project.sh client-<slug>` and copy your 4 custom automation skills (`ghl-architect`, `make-architect`, `client-discovery`, `portfolio-packager`) into it.

### Step 2: Run Discovery & Spec Before Touching Any Tool
Paste the client's job post / call notes into Claude Code or Antigravity:
> `Read .agents/skills/client-discovery/SKILL.md. Turn these client notes into a 1-page SPEC.md with platform choice, JSON data contract, deterministic vs AI split, 5 edge cases, ROI math, and 3 acceptance test payloads. Flag any missing info I need to ask the client.`

*(Use `/grill-me` right after to stress-test your spec before quoting a price!)*

### Step 3: Build & Break-Test in Your Unraid Sandbox First
- Build on **`n8n-lab.rmdonesa.com`** (or your GHL Sandbox) using synthetic mock data — **never** develop on a live client production CRM or inbox.
- Write a `tests/fire-webhook.sh` script with their edge cases and verify 100% pass rate before demoing.

### Step 4: Deploy to Client Infrastructure Safely
- Export credential-free JSON from `n8n-lab` → import into the client's n8n Cloud / self-hosted VPS (or Make/GHL sub-account).
- Let the client (or you on a screen-share) bind their live OAuth/API credentials inside their own vault.
- Attach a global Error Trigger alert channel (client Slack/email + your monitoring alert if on retainer).

### Step 5: Hand Over Like a Senior Engineer
Deliver a 1-page handover doc (auto-drafted from your `SPEC.md`):
- Architecture diagram, credential list (names only, no keys), what happens when an API fails, how to pause/resume the workflow, and a 2-minute Loom walkthrough.
- Pitch a **monthly maintenance & monitoring retainer** (e.g., API drift fixes, prompt tuning, monthly execution audit).

### Step 6: Compound Your Skills
After every client project, spend 10 minutes adding any new API gotcha, webhook quirk, or reusable pattern back into `.agents/skills/` inside `~/projects/automation-studio/` — so every future client takes half the time.
