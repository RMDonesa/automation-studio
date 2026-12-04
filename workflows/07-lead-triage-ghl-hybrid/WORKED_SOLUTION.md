# Case 07 Worked Solution: AI Lead Enrichment, Scoring & CRM Router (The Flagship Hybrid)

> **Client Brief:** *"Leads from our website and Meta Ads have huge variance — some are \$5k enterprise buyers, others are spam or tire-kickers. Research the lead's company automatically, score them Hot/Warm/Cold/Spam with AI, block spam from polluting our CRM, upsert real leads into GoHighLevel with custom fields and pipeline stage, and alert sales in under 60 seconds."*

---

## Platform & Cost Comparison (What to Tell a Client — 2,000 Leads/Month)

| Platform Stack | Billing Mechanism | Est. Monthly Cost (2k Leads) | Pros | Cons | Handover Ease |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **GoHighLevel + n8n** ⭐ | GHL (\$97+) + n8n Self-Hosted (\$0–\$10 VPS) or Cloud (€20) | **\$97–\$120/mo** (+ ~\$3 LLM) | Best of both worlds: GHL handles CRM/SMS/pipelines; n8n handles web scraping, AI scoring, spam blocking, & zero-cost scaling. | Two tools (GHL + n8n), though cleanly separated via 1 webhook + 1 PIT token. | n8n `.json` + GHL Custom Fields |
| **GoHighLevel + Make.com** | GHL (\$97+) + Make (~6 credits/lead = 12k credits) | **\$110–\$125/mo** (+ LLM) | Great if client refuses self-hosting and wants visual cloud middleware. | Scraping & cleaning messy website HTML is clunkier in Make than n8n. | Make Blueprint `.json` |
| **HubSpot + Zapier** | HubSpot Starter/Pro + Zapier (~10k tasks) | **\$200–\$450+/mo** | Ideal if the client *already* runs HubSpot and refuses to switch CRMs. | Zapier tasks get pricey fast; enrichment requires paid Clearbit/Apollo add-ons. | Zap template link |
| **Activepieces + GHL / NocoDB** | Self-hosted (\$0) or Cloud (\$20) | **\$10–\$117/mo** | Simpler Zapier-like UI with MIT open-source self-hosting. | Smaller community & fewer prebuilt AI patterns than n8n. | Export flow `.json` |

**Freelancer Recommendation:** This **GHL + n8n Hybrid** is the #1 highest-paying freelance automation pattern right now. If the client already uses HubSpot/Pipedrive instead of GHL, swap ONLY Step 6 (the CRM upsert node) — the enrichment & AI brain stays 100% identical!

---

## Solution A: Step-by-Step in n8n + GoHighLevel API v2

```mermaid
flowchart LR
    L1["1. Webhook Trigger (Web Form / Meta Ad)"] --> L2["2. IF: Free Email Domain Check (@gmail?)"]
    L2 -->|Business Domain| L3["3. HTTP Request (Scrape Homepage, 5s Timeout)"]
    L2 -->|Free Email| L4["4. Basic LLM Chain + Structured Output (Score & Tier)"]
    L3 --> L4
    L4 --> L5["5. Switch Node (Hot / Warm-Cold / Spam)"]
    L5 -->|Spam| L6S["6a. Log to NocoDB Audit Only (Block from CRM!)"]
    L5 -->|Hot / Warm / Cold| L6G["6b. HTTP Request: GHL API v2 /contacts/upsert"]
    L6G --> L7["7. If Hot -> Instant Telegram/Slack Alert + GHL SMS"]
```

### Step 1 — Trigger: `Webhook` Node (`POST /webhook/lead-intake`)
- **What it does simply:** Receives instant JSON payloads from any web form (WordPress, Webflow, Framer, Typeform, Tally) or Meta Lead Ad.
- **Key UI settings:** HTTP Method: `POST`. Authentication: `Header Auth` (`X-Webhook-Secret`) so random internet bots can't spam your endpoint.
- **Other client use cases:** Stripe checkout webhooks, Calendly booking webhooks, GHL outbound webhooks.

### Step 2 & 3 — Smart Free Enrichment: `IF` Node + `HTTP Request` + `HTML` (Extract Text)
- **What it does simply:** Extracts the domain from `email` (e.g., `acme-logistics.com`). If it's a free email (`gmail.com`, `yahoo.com`, `outlook.com`), **skips scraping** cleanly. Otherwise, fetches the company's homepage and strips HTML tags into plain text so the AI knows *what the company actually does* — for **\$0** (no \$99/mo Clearbit subscription needed!).
- **CRITICAL UI Safety Setting:** On the `HTTP Request` node → **Settings tab** → set **Timeout = `5000` ms** and **On Error = `Continue (using error output)`** (or `Continue`). If a prospect's website is slow or broken, the lead STILL gets processed instead of crashing!
- **Other client use cases:** Competitor price monitoring, summarizing news articles before posting to Slack, checking if a client's website is up.

### Step 4 — AI Lead Qualifier: `Basic LLM Chain` + `Structured Output Parser`
- **What it does simply:** Reads the form message + budget + website summary and outputs strict JSON: `{ score: 0-100, tier: "Hot"|"Warm"|"Cold"|"Spam", company_summary, detected_pain_point, suggested_first_reply, red_flags[] }`.
- **Why clients pay \$1,500+ for this:** Sales reps don't just see a name and email — they get a 10-second briefing + a ready-to-send personalized opener!
- **Other client use cases:** Scoring job applicants against a rubric, qualifying real estate seller motivation, triaging incoming partnership pitches.

### Step 5 — Gatekeeper: `Switch` Node
- **What it does simply:** Separates `Spam` (blocked from ever touching GoHighLevel!) from `Hot` (priority alert + instant response) and `Warm`/`Cold` (nurture sequence).

### Step 6b — CRM Writeback: `HTTP Request` → GoHighLevel API v2 (`/contacts/upsert`)
- **What it does simply:** Creates or updates the lead inside GoHighLevel cleanly with **zero duplicate contacts** (even if the lead submits the form twice!) and attaches custom fields + a **loop-prevention tag**.
- **Exact GHL API v2 Settings (Memorize these — you'll use them on every GHL gig!):**
  - Method: `POST`
  - URL: `https://services.leadconnectorhq.com/contacts/upsert`
  - Headers:
    - `Authorization: Bearer <GHL_PIT_TOKEN>` *(stored in n8n Header Auth Credential — never pasted in plain JSON!)*
    - `Version: 2021-07-28` *(mandatory on GHL API v2!)*
    - `Content-Type: application/json`
  - JSON Body:
    ```json
    {
      "locationId": "YOUR_LOCATION_ID",
      "firstName": "{{ $('Webhook').item.json.body.first_name }}",
      "lastName": "{{ $('Webhook').item.json.body.last_name }}",
      "email": "{{ $('Webhook').item.json.body.email }}",
      "phone": "{{ $('Webhook').item.json.body.phone }}",
      "tags": ["ai:{{ $json.tier.toLowerCase() }}", "sync:n8n"],
      "customFields": [
        { "key": "ai_lead_score", "field_value": "{{ $json.score }}" },
        { "key": "ai_summary", "field_value": "{{ $json.company_summary }}" }
      ]
    }
    ```
  - **Pro Guardrail (`sync:n8n` tag):** If GHL also has an outbound webhook on "Contact Updated", add a filter in GHL to ignore contacts tagged `sync:n8n` so GHL and n8n never trigger an infinite loop!
- **Other client use cases:** Syncing Shopify buyers into GHL, updating HubSpot deals (`PATCH /crm/v3/objects/deals`), syncing Stripe MRR into CRM custom fields.

### Step 7 — Instant Sales Alert: `IF` (`tier == Hot`) → `Telegram / Slack`
- **What it does simply:** Pings the sales rep within 15 seconds with the score, company summary, and copy-paste first reply. Meanwhile, inside GHL, a simple native trigger (`Tag Added: ai:hot`) fires the instant SMS + creates the Hot Opportunity!

---

## How the Same Problem Looks in Make.com & Zapier
- **Make.com:** `Custom Webhook` → `Router` (Filter: business email vs Gmail) → `HTTP: Make a Request` + `Text Parser: HTML to Text` → `OpenAI (JSON Mode)` → `JSON Parse` → `Router` (Block Spam!) → **`LeadConnector / HighLevel: Upsert a Contact`** (native module!) → `Slack`.
- **Zapier:** `Webhooks by Zapier` → `Filter` (skip spam) → `AI by Zapier` → `LeadConnector: Add/Update Contact` → `Paths` (Hot → Slack + SMS). *(Note: Zapier's native LeadConnector app works fast for simple fields, though custom API v2 headers are easier in n8n/Make.)*

---

## Replication & Handover Checklist
1. You already have 3 ready-to-fire test payloads in `workflows/07-lead-triage-ghl-hybrid/fixtures/` (`lead-hot.json`, `lead-cold-gmail.json`, `lead-spam.json`) and a test script `tests/fire-webhook.sh`!
2. Start by testing Steps 1–5 + NocoDB on `http://10.0.100.5:15678`, then swap in your free **GHL Developer Sandbox PIT** for Step 6b!
3. **Client Handover:** Give the client the clean n8n `.json` (or Make Blueprint), ask them to generate a scoped PIT inside their GHL Settings (takes 60 seconds on a Zoom call), bind it in their credential vault, and verify with 1 test lead.
