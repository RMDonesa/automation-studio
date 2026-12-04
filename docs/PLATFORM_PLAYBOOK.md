# Freelancer's Automation Platform Playbook (Pricing, Mechanics, Pros & Cons)

When a client asks *"Which tool should we use, and how much will it cost us every month?"*, **this is your cheat sheet**. Understanding how each platform meters usage is what turns you from a button-clicker into a trusted automation consultant.

---

## 1. The 5 Billing Mechanisms (Memorize These!)

A workflow that costs **\$5/month** on one platform can cost **\$300/month** on another purely because of **how usage is counted**:

| Billing Unit | Used By | How It Counts | Watch-Out Trap for Clients |
| :--- | :--- | :--- | :--- |
| **Per Successful Task** | Zapier | Every completed action step = 1 task (triggers, filters, paths, formatters are free). | Loops and multi-step flows multiply tasks fast (5,000 orders × 5 steps = 25,000 tasks!). |
| **Per Credit / Operation** | Make.com | Every module that runs (including triggers & each loop iteration) = 1+ credit. Routers/error handlers free. | Polling triggers checking every 1 min burn 43,200 credits/mo even when idle! Always use Webhooks. |
| **Per Workflow Execution** | n8n Cloud, Activepieces Cloud | 1 full run from start to finish = 1 execution — whether it has 2 nodes or 40 nodes with loops! | Sub-workflows count as separate executions; chat loops can rack up runs. |
| **Self-Hosted Infrastructure** | n8n CE, Activepieces CE | **\$0 per execution.** Pay only for your server/VPS (\$6–\$25/mo) + LLM API tokens. | Client needs basic Docker/VPS hosting (or pays **you** a \$150–\$500/mo maintenance retainer!). |
| **Flat Seat / Contact / Minute** | GHL, ManyChat, Power Automate, Retell/Vapi | Flat CRM tier (GHL), active audience size (ManyChat), per-user/bot (Power Automate), per-minute (Voice AI). | Viral social posts spike ManyChat tiers; unattended Microsoft bots cost \$150+/mo. |

---

## 2. Master Platform Comparison (10 Platforms Clients Ask About)

*Prices reflect typical 2025/2026 entry annual-billed tiers (monthly billing is ~20–30% higher).*

| Platform | Billing Metric | Entry Paid Cost | Free Tier | Pros | Cons | Best Client Fit |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **n8n (Self-Hosted)** | Server only | **\$0** (+ \$6–\$20 VPS) | Unlimited | Unlimited runs/loops, best native AI Agents/RAG, JS/Python code, full data privacy, easy JSON handover. | Needs Docker/VPS hosting & occasional updates. | High-volume ops, AI agents/OCR, privacy-sensitive clients, Zapier refugees. |
| **n8n Cloud** | Per Execution | **~€20/mo** (2,500 runs) | 14-day trial | Zero server management + still bills per full run (loops don't explode cost). | Smaller native app count than Zapier (solved with HTTP Request node). | SMBs wanting n8n power without managing a VPS. |
| **Make.com** | Per Credit / Op | **~\$9/mo** (10k credits) | 1,000 credits/mo | Super visual canvas, 3,500+ connectors, built-in Data Stores, great `Break/Resume` error handling, Blueprint JSON export. | Loops multiply credits quickly; complex data transforms harder than n8n Code nodes. | Cloud-only SMBs, e-com & marketing teams (< 30k ops/mo) outgrowing Zapier. |
| **Zapier** | Per Task | **~\$20/mo** (750 tasks) | 100 tasks (2-step) | 10,000+ apps (everyone has a Zapier connector), fastest 2-step glue, familiar to non-tech founders. | Very expensive at scale; weak binary/loop handling; triggers can feel rigid. | Low-volume founders needing obscure SaaS connectors fast, OR your migration pipeline! |
| **GoHighLevel (GHL)** | Flat CRM Tier | **\$97 / \$297 / \$497/mo** | 14-day trial (free Dev Sandbox) | All-in-one CRM + pipelines + calendars + SMS/Email + reviews + Snapshots; internal workflows cost \$0 extra. | Overkill if client already loves HubSpot/Salesforce; external API/AI logic still better in n8n/Make. | Local businesses (clinics, roofers, real estate, gyms) & marketing agencies. |
| **Microsoft Power Automate** | Per User / Per Bot | **\$15/user/mo** (or \$150+/bot) | Basic M365 included | Native to Outlook, Teams, SharePoint, Excel, Dynamics, plus Desktop RPA for legacy Windows apps. | Confusing Microsoft licensing; slow UI; expensive once you need Premium/HTTP connectors. | Corporate / enterprise clients locked into Microsoft 365 & SharePoint. |
| **ManyChat** | Active Contacts | **~\$15–\$29/mo** (scales to \$199+) | 25 contacts | Undisputed king of Instagram/Facebook comment-to-DM & WhatsApp marketing funnels; Meta-approved. | Not a real CRM; bill jumps sharply if a reel goes viral; Meta charges extra for WhatsApp templates. | Creators, coaches, e-commerce brands & local businesses running IG/FB ads. |
| **Activepieces** | Self-Hosted \$0 / Credits | **\$0** (MIT) or **~\$20/mo** (10k) | 1,000 tasks/mo | True MIT open-source (even more permissive than n8n), simpler Zapier-like UI for non-tech clients. | Smaller ecosystem (~760 pieces) & less mature AI/RAG tooling than n8n. | Clients wanting a simpler self-hosted Zapier replacement with MIT licensing. |
| **Gumloop** | AI Credits | **~\$37/mo** (20k credits) | 14-day trial | AI-first canvas with built-in web scraping, PDF reading, & LLM chaining; unlimited team seats. | Credit burn on heavy LLM loops is harder to predict; no permanent free tier. | Content, SEO, & sales-research teams wanting pure AI pipelines without API setup. |
| **Retell AI / Vapi** | Per Voice Minute | **~\$0.07–\$0.31/min** + \$2/mo number | Small free credit | Ultra-low-latency conversational phone agents that book appointments & query webhooks mid-call. | Per-minute costs add up on long calls; needs careful prompt + webhook latency tuning. | Clinics, home services, real estate, & agencies selling 24/7 AI receptionists. |
| **Native (Airtable / HubSpot / Shopify Flow)** | Included in app | **\$0 extra** (tier-gated) | Depends on app | Zero extra vendor, zero webhook latency, easiest client handover when logic stays inside 1 app. | Limited cross-app logic and weak custom AI orchestration. | Always check this FIRST! Never bill a client for Zapier if Shopify Flow or Airtable Automations already does it. |

---

## 3. Real Cost Benchmark (Show This to Clients!)

**Scenario:** 5,000 inbound leads or orders/month, each running a **5-step workflow** (Trigger + Enrich + AI Score + CRM Upsert + Slack Alert).

| Platform | Monthly Usage Consumed | Approx. Monthly Platform Cost |
| :--- | :--- | :--- |
| **Zapier** | 5,000 × 4 action steps = **20,000 tasks** | **~\$200–\$300+/mo** |
| **Make.com** | 5,000 × 5 modules = **25,000 credits** | **~\$30–\$50/mo** |
| **n8n Cloud** | **5,000 executions** | **~€20–€50/mo** |
| **n8n Self-Hosted (VPS)** | **Unlimited** | **~\$10–\$20/mo** (VPS only!) |
| **GoHighLevel (if internal)** | **Included** | **\$0 extra** (part of \$97+ CRM) |

*(Add LLM API cost separately: ~5,000 calls on `gemini-2.5-flash` or `gpt-4o-mini` typically costs **\$2–\$8/month** total!)*

---

## 4. The Freelancer's Decision Tree ("Which Tool Do I Recommend?")

1. **Does it live 100% inside 1 app they already pay for (GHL, HubSpot, Airtable, Shopify, M365)?**
   → Use **Native Workflows / Power Automate** first. Clients love honesty when you save them a subscription.
2. **Is it Instagram/Facebook comment-to-DM or social lead capture?**
   → **ManyChat** (front-end DM capture) → Webhook into **n8n / Make / GHL** (backend CRM & AI).
3. **Is it a local business or agency needing CRM + pipelines + SMS + calendars + reviews?**
   → **GoHighLevel** (frontend CRM) + **n8n or Make** (only for heavy AI/enrichment/external DBs).
4. **Is it low-volume (< 1,000 runs/mo) simple glue between obscure SaaS apps for a non-tech founder?**
   → **Zapier** or **Make.com** (easiest cloud handover, zero server ops).
5. **Is it high-volume (> 2,000 runs/mo), heavy loops, OCR/PDFs, RAG AI agents, custom APIs, or privacy-sensitive data?**
   → **n8n** (Self-Hosted or Cloud) — unbeatable ROI and technical ceiling.
6. **Is it inbound/outbound phone calls?**
   → **Retell AI / Vapi** (or GHL Voice AI) wired via webhooks to **n8n / GHL** for live calendar booking.
