# Case 02 Worked Solution: AI Support & Executive Email Triage Copilot (Draft-First)

> **Client Brief:** *"My inbox gets 80+ mixed emails a day — urgent client bugs, sales leads, billing receipts, and spam. Auto-label everything, ignore newsletters at zero AI cost, draft context-aware replies inside Gmail (never auto-send!), route receipts to our accounting workflow, and send me an 8 AM daily summary."*

---

## Platform & Cost Comparison (What to Tell a Client — 2,500 Emails/Month)

| Platform | Billing Mechanism | Est. Monthly Cost (2.5k Emails) | Pros | Cons | Handover Ease |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **n8n (Self-Hosted / Cloud)** ⭐ | Per Execution (or \$0 self-hosted) | **\$0–€20/mo** (+ ~\$2 LLM) | Zero-cost pre-filter, native threaded Gmail Drafts, easy Sub-Workflow chaining into Case 01. | Needs Gmail OAuth setup (Google Cloud Console) if self-hosted. | Export/import `.json` |
| **Make.com** | Per Credit (~5 ops/real email) | **~\$9–\$16/mo** (+ LLM) | 1-click Gmail OAuth (no Google Cloud Console!), clean visual Router branches. | Polling Gmail every 5 min burns ~8,640 idle check credits/mo — set interval to 15 min! | Import Blueprint `.json` |
| **Zapier** | Per Task (~4 tasks/real email) | **~\$100–\$150/mo** (+ LLM) | 1-click Gmail OAuth + free `Filter by Zapier` step (filtered spam costs 0 tasks!). | Multi-branch `Paths` + 2,500 emails/mo pushes into expensive task tiers quickly. | Share Zap template |
| **Power Automate** | M365 + Premium (\$15/mo) | **\$0–\$15/user/mo** (+ LLM) | Best if client uses **Outlook / Microsoft 365** (`Create Draft` in Outlook + Teams digest). | Calling external OpenAI/Gemini requires the \$15/mo Premium HTTP connector. | Export Solution `.zip` |

**Freelancer Recommendation:** If the client uses **Google Workspace** and wants fast OAuth with low volume, **Make.com** is super quick to hand over. If volume is high or you're chaining into other AI workflows (like Case 01 Receipt OCR or Case 03 RAG), **n8n** wins on cost and modularity. If they run **Outlook/M365**, use **Power Automate**.

---

## Solution A: Step-by-Step in n8n (Primary Build)

```mermaid
flowchart LR
    E1["1. Gmail Trigger (New Email)"] --> E2["2. IF Pre-Filter (Zero AI Cost)"]
    E2 -->|Noise / Bounce| STOP["Stop (0 LLM Tokens)"]
    E2 -->|Real Human Email| E3["3. Text Classifier (AI)"]
    E3 -->|Urgent / Support| E4A["4a. Gmail Label + AI Draft + Telegram Alert"]
    E3 -->|Sales Lead| E4B["4b. Gmail Label + CRM / Case 07"]
    E3 -->|Billing Receipt| E4C["4c. Execute Sub-Workflow (Case 01)"]
    E3 -->|Newsletter| E4D["4d. Apply Label + Archive"]
    SCHED["5. Schedule Trigger (08:00 AM)"] --> DIG["6. Gmail Get Unread -> AI Summary -> Telegram"]
```

### Step 1 — Trigger: `Gmail Trigger`
- **What it does simply:** Watches the inbox for incoming emails and pulls sender, subject, body, and `threadId`.
- **Key UI settings:** Poll Time: `Every 5 Minutes` (or `Every 15 Minutes`). Event: `Message Received`. Toggle **`Simplify: ON`** so body text is clean.
- **Other client use cases:** Parsing Airbnb/Shopify/Stripe notification emails, capturing leads from contact forms that only send emails.

### Step 2 — Zero-Cost Noise Gate: `IF` Node
- **What it does simply:** Blocks obvious automated junk (bounces, `noreply@`, `mailer-daemon`, your own sent emails) *before* spending a single AI token.
- **Key UI settings:** Combine with `AND`:
  - `{{ $json.from }}` `does not contain` `noreply`
  - `{{ $json.from }}` `does not contain` `mailer-daemon`
  - `{{ $json.headers['list-unsubscribe'] }}` `is empty` *(catches 90% of marketing blasts instantly!)*
- **Other client use cases:** Filtering bot form submissions, ignoring test webhooks, skipping weekends/holidays before firing alerts.

### Step 3 — AI Router: `Text Classifier` Node (+ Gemini/OpenAI Chat Model)
- **What it does simply:** A dedicated n8n AI node that reads the email and automatically creates **one output arrow per category** — no manual Switch node needed!
- **Key UI settings:** Input Text: `Subject: {{ $json.subject }}\nFrom: {{ $json.from }}\nBody: {{ $json.text.slice(0, 2000) }}` *(always `.slice(0, 2000)` so giant email chains don't burn tokens!)*. Add 4 categories with short descriptions: `Urgent_Client`, `Support_Question`, `Sales_Lead`, `Billing_Receipt`.
- **Other client use cases:** Sorting customer feedback (Bug / Feature Request / Praise), tagging Helpdesk tickets by department (Billing / Tech / Refund), classifying incoming WhatsApp/SMS intent.

### Step 4a — High-Trust Reply: `Gmail` (`Add Label` + `Create Draft`) + `Basic LLM Chain`
- **What it does simply:** Labels the email, asks AI to write a polite, concise reply using your tone guidelines, and saves it as a **Gmail Draft inside the exact same email thread** — so a human just clicks **Send** (zero risk of an AI embarrassing the client!).
- **Key UI settings:**
  - `Gmail → Label → Add`: pass `Message ID = {{ $('Gmail Trigger').item.json.id }}`.
  - `Gmail → Draft → Create`: set **`Thread ID = {{ $('Gmail Trigger').item.json.threadId }}`** (critical so it attaches as a reply, not a brand-new email!).
- **Other client use cases:** Drafting proposals/quotes for sales reps, preparing polite responses to 1-star Google Reviews before publishing.

### Step 4c — Modular Chaining: `Execute Sub-Workflow` Node
- **What it does simply:** Hands off any `Billing_Receipt` email straight to your **Case 01** workflow instead of duplicating 10 nodes here.
- **Key UI settings:** Source: `Database` → pick your Case 01 workflow.
- **Other client use cases:** Shared "Send Error Alert" sub-workflow, shared "Upsert CRM Contact" adapter (Case 07), shared "Log Audit Row" utility.

### Step 5 & 6 — Morning Briefing: `Schedule Trigger` → `Gmail (Get Many)` → `Aggregate` → `Basic LLM Chain` → `Telegram`
- **What it does simply:** Every morning at 8:00 AM, fetches emails labeled `Urgent_Client` or `Sales_Lead` from the last 24 hours, bundles them into **one list** (`Aggregate` node — so you make 1 AI call instead of 20!), summarizes top 5 priorities, and sends one clean Telegram digest.
- **Other client use cases:** Daily sales pipeline report, weekly Stripe revenue digest, Monday morning overdue-task summary in Slack.

---

## How the Same Problem Looks in Make.com, Zapier & Power Automate
- **Make.com:** `Gmail: Watch Emails` (set interval to 15 min!) → Filter (`from` does not contain `noreply`) → `OpenAI: Create Completion (JSON)` → `JSON Parse` → `Router` with 4 arrows (each arrow has a Filter for category) → `Gmail: Modify Labels` + `Gmail: Create a Draft`. *(Tip: Make's 1-click Google OAuth is much faster for non-technical clients than self-hosted n8n's Google Cloud Console setup!)*
- **Zapier:** `Gmail: New Email` → `Filter by Zapier` (**free**, 0 tasks!) → `AI by Zapier` (classify + draft) → `Paths by Zapier` (Urgent / Support / Billing) → `Gmail: Create Draft`.
- **Power Automate:** `When a new email arrives (V3 - Outlook)` → `Condition` (skip `noreply`) → `HTTP` (OpenAI/Gemini JSON) → `Switch` → `Outlook: Create Draft` + `Post message in a chat or channel (Teams)`.

---

## Replication & Handover Checklist
1. Create a **dedicated test Gmail** account (never test on your main inbox) and create 4 labels: `AI-Urgent`, `AI-Support`, `AI-Sales`, `AI-Billing`.
2. Build Steps 1 → 4a first; send yourself 3 test emails (an urgent bug, a newsletter with an unsubscribe link, and a billing invoice).
3. Verify: newsletter stops at Step 2 (`0` AI tokens), urgent email gets labeled + threaded Draft appears in Gmail without sending!
4. **Client Handover:** Export clean `.json` (n8n) or Blueprint (Make), plus a 1-page doc listing the 4 Gmail labels to create and how to edit the AI tone prompt.
