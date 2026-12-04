# Case 01 Worked Solution: AI Email Receipt & Invoice Extractor with Approval Gate

> **Client Brief:** *"Our ops team wastes 6 hours/week opening emailed PDF invoices and phone photos of receipts, typing totals into a tracker, and chasing manager sign-off for purchases over \$200. Automate extraction, catch duplicates or mismatched math, auto-log small approved vendors into our table, and alert our manager on Telegram/Slack for anything over \$200 or unknown vendors."*

---

## Platform & Cost Comparison (What to Tell a Client — 1,000 Receipts/Month)

| Platform | Billing Mechanism | Est. Monthly Cost (1k Receipts) | Pros | Cons | Handover Ease |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **n8n (Self-Hosted)** ⭐ | Server only (+ ~\$2 LLM API) | **\$6–\$20/mo** (VPS) | Unlimited runs, best binary/PDF + strict JSON + Telegram HITL, 100% data privacy. | Needs VPS/Docker hosting (great retainer upsell for you!). | Export/import `.json` |
| **Make.com** | Per Credit (~7 ops/receipt) | **~\$9–\$16/mo** (+ LLM) | Visual canvas, built-in **Data Store** for dedupe, zero servers, `Break` auto-retry. | Multi-attachment emails multiply ops; Excel-like formulas harder than JS math. | Import Blueprint `.json` |
| **Zapier** | Per Task (~5 tasks/receipt) | **~\$70–\$100/mo** (+ LLM) | Fastest for non-tech teams; 10,000+ accounting connectors (QuickBooks/Xero). | Clunky binary PDF OCR handling; expensive once volume exceeds 750 tasks/mo. | Share Zap template link |
| **Power Automate** | Per User / AI Builder credits | **\$15/user + AI credits** | Native for corporate **Outlook + SharePoint + Teams** approvals (built-in "Start and wait for an approval" card!). | Confusing licensing; AI Builder add-on costs extra fast. | Export Solution `.zip` |
| **GoHighLevel** | Flat CRM (\$97+) | **Wrong tool** | N/A — GHL is a sales CRM, not an accounting/OCR engine. | Cannot parse PDF line items or run math guardrails natively. | N/A |

**Freelancer Recommendation:** Recommend **n8n** for ops-heavy or privacy-conscious SMBs, **Make.com** for cloud-only SMBs under 1k receipts/mo, and **Power Automate** *only* if the client is a strict Microsoft 365 (Outlook/Teams/SharePoint) company.

*(Bonus — how Zapier & Power Automate differ here: in **Zapier**, you use `Gmail → New Attachment` + `AI by Zapier / OpenAI` + `Storage by Zapier` (dedupe) + `Paths` (Auto vs Review) + `Slack`; in **Power Automate**, you use `When a new email arrives (Outlook)` → `AI Builder / HTTP to OpenAI` → `Start and wait for an approval` (native Teams button!) → `SharePoint / Excel`.)*

---

## Solution A: Step-by-Step in n8n (Build This First on `http://10.0.100.5:15678`)

```mermaid
flowchart LR
    S1["1. Form / Gmail Trigger"] --> S2["2. Basic LLM Chain + Structured Output"]
    S2 --> S3["3. Code Node (Dedupe Hash + Math Check)"]
    S3 --> S4["4. NocoDB Search (Duplicate Check)"]
    S4 --> S5["5. IF Node (New vs Duplicate)"]
    S5 -->|Duplicate| S5B["Stop / Respond Duplicate"]
    S5 -->|New| S6["6. Switch Node (Auto-Approve vs Manager Review)"]
    S6 -->|Auto-Approve| S7A["7a. NocoDB Create Row (APPROVED)"]
    S6 -->|Review Needed| S7B["7b. NocoDB Create Row (PENDING) -> Telegram Alert"]
```

*(Tip for your very first run on LAN: start with **Step 1 = n8n Form Trigger** so you can upload a receipt photo/PDF right from your browser at `http://10.0.100.5:15678` without setting up Gmail OAuth or Cloudflare first! Swap in **Gmail Trigger** once the core flow works.)*

### Step 1 — Trigger: `n8n Form Trigger` (or `Gmail Trigger`)
- **What it does simply:** Starts the workflow automatically the moment a receipt arrives — either when someone uploads a file in a built-in web form, or when a new email with an attachment hits Gmail.
- **Key UI settings:**
  - *For quick LAN testing:* Add **`On form submission`** → add a `File` field named `receipt` (accept `.pdf,.png,.jpg`) + an optional `Text` field `submitted_by`.
  - *For Gmail production:* Add **`Gmail Trigger`** → Event: `Message Received` → Filters → `Search`: `has:attachment label:Receipts` → toggle **`Download Attachments: ON`** (this puts the file into n8n's `$binary` channel).
- **Other client use cases you'll reuse this for:**
  - `Form Trigger`: Client onboarding portals, IT ticket submission, internal expense forms, live portfolio demos on your website!
  - `Gmail Trigger`: Support ticket routing, lead capture from Zillow/Airbnb/Stripe emails, executive inbox triage (Case 02).

### Step 2 — AI Extraction: `Basic LLM Chain` + `Chat Model` (Gemini / OpenAI) + `Structured Output Parser`
- **What it does simply:** Reads the messy receipt text/image and forces the AI to return clean, predictable JSON fields (`vendor`, `total`, `tax`, `confidence_score`) instead of a rambling paragraph.
- **Key UI settings:**
  - Add **`Basic LLM Chain`** → attach a **`Google Gemini Chat Model`** (e.g., `gemini-2.5-flash` — cheap & natively reads PDFs/images!) or **`OpenAI Chat Model`** (`gpt-4o-mini`).
  - Toggle **`Require Specific Output Format: ON`** → attach **`Structured Output Parser`** → click **`Generate From JSON Example`** and paste:
    ```json
    {
      "vendor": "Cloudflare",
      "invoice_number": "CF-2026-1201",
      "invoice_date": "2026-12-01",
      "currency": "USD",
      "subtotal": 20.00,
      "tax": 0.00,
      "total": 20.00,
      "category": "Software",
      "confidence_score": 0.96
    }
    ```
  - System prompt: *"Extract receipt/invoice fields strictly from the provided document. Never guess missing numbers; set confidence_score below 0.7 if anything is blurry, unreadable, or missing."*
- **Other client use cases you'll reuse this for:**
  - Extracting data from resumes/CVs into HR spreadsheets, parsing shipping manifests/BOLs, scoring inbound sales leads into `{ score, tier, summary }` (Case 07), classifying support tickets (Case 02).

### Step 3 — Guardrail Math & Fingerprint: `Code` Node (JavaScript)
- **What it does simply:** Runs 100% reliable math and creates a unique fingerprint (`dedupe_key`) for the receipt. **Golden rule:** Never trust an LLM to do accounting math or threshold logic — do deterministic checks in code!
- **Key UI settings:**
  - Mode: `Run Once for Each Item`, Language: `JavaScript`.
  - Logic:
    ```js
    const d = $input.item.json.output || $input.item.json;
    const subtotal = Number(d.subtotal || 0);
    const tax = Number(d.tax || 0);
    const total = Number(d.total || 0);
    const confidence = Number(d.confidence_score || 0);

    const mathOk = total > 0 && Math.abs((subtotal + tax) - total) <= 0.02;
    const dedupeKey = `${(d.vendor || 'unknown').toLowerCase().trim()}|${d.invoice_number || 'none'}|${total.toFixed(2)}|${d.invoice_date || 'nodate'}`;

    const approvedVendors = ['cloudflare', 'aws', 'google', 'digitalocean'];
    const isApprovedVendor = approvedVendors.some(v => (d.vendor || '').toLowerCase().includes(v));

    let decision = 'AUTO_APPROVE';
    let reason = 'Approved vendor under $200';
    if (!mathOk) { decision = 'REVIEW'; reason = 'Subtotal + tax does not match total'; }
    else if (confidence < 0.85) { decision = 'REVIEW'; reason = 'Low AI OCR confidence'; }
    else if (total > 200) { decision = 'REVIEW'; reason = 'Amount exceeds $200 limit'; }
    else if (!isApprovedVendor) { decision = 'REVIEW'; reason = 'Vendor not on pre-approved list'; }

    return { ...d, dedupe_key: dedupeKey, math_ok: mathOk, decision, reason };
    ```
- **Other client use cases you'll reuse this for:**
  - Generating idempotency keys for Stripe/Shopify webhooks, stripping HTML from emails to cut LLM token costs, timezone quiet-hours checks (Case 08), normalizing messy phone numbers before pushing to GoHighLevel (Case 07).

### Step 4 — Duplicate Check: `NocoDB` Node (or `Google Sheets` → `Get Row(s)`)
- **What it does simply:** Looks up `dedupe_key` in your database/table to see if this exact invoice was already processed before.
- **Key UI settings:**
  - Resource: `Row`, Operation: `Get Many`, Table: `receipts`, Filter: `(dedupe_key,eq,{{ $json.dedupe_key }})`.
  - In **Settings** tab of this node, toggle **`Always Output Data: ON`**! *(Crucial n8n trick: if 0 rows match, n8n normally stops the workflow dead unless `Always Output Data` is enabled!)*
- **Other client use cases you'll reuse this for:**
  - Checking if a lead already exists before creating a duplicate CRM entry, looking up a customer's VIP tier or active subscription status before an AI chatbot replies.

### Step 5 — Branching Gate #1: `IF` Node
- **What it does simply:** Splits the path into two branches: **True** (already exists → stop safely) vs **False** (brand-new receipt → continue).
- **Key UI settings:** Condition: `{{ $json.Id }}` `is empty` (if empty → it's a new receipt!).
- **Other client use cases you'll reuse this for:**
  - Skipping spam/free-email domains, checking `human_takeover == true` in chatbots (Case 03), filtering out `STOP` opt-outs in SMS campaigns (Case 08).

### Step 6 — Branching Gate #2: `Switch` Node (or second `IF` Node)
- **What it does simply:** Routes the new receipt based on `decision` from Step 3 (`AUTO_APPROVE` vs `REVIEW`).
- **Key UI settings:** Value to compare: `{{ $('Code').item.json.decision }}` → Rule 1: `equals AUTO_APPROVE`, Rule 2: `equals REVIEW`.
- **Other client use cases you'll reuse this for:**
  - Multi-tier lead routing (`Hot` / `Warm` / `Cold` / `Spam` in Case 07), email triage (`Urgent` / `Support` / `Sales` / `Billing` in Case 02).

### Step 7a & 7b — Action: `NocoDB` (`Create Row`) + `Telegram` (`Send a Text Message`)
- **What it does simply:**
  - **Auto-Approve branch (7a):** Saves the receipt row with `status = APPROVED` — zero human effort.
  - **Review branch (7b):** Saves the receipt row with `status = PENDING` AND pings the manager on Telegram with vendor, total, reason, and (optional v2 once Cloudflare Tunnel is wired) inline **Approve / Reject** buttons that call a second n8n webhook to update the row!
- **Other client use cases you'll reuse this for:**
  - Instant hot-lead alerts to sales reps, daily founder digests, server/workflow failure alerts, 1-click "Approve Draft" copilot workflows.

### Step 8 — Safety Net: `Error Trigger` (Separate 2-Node Workflow)
- **What it does simply:** If ANY node crashes (e.g., OpenAI API timeout, NocoDB down), n8n automatically fires this backup workflow and alerts you on Telegram with the exact failed node name and error message.
- **Key UI settings:** Create a 2-node workflow (`Error Trigger` → `Telegram Send Message`), then open Case 01's **Settings (top-right `...`) → Error Workflow** and select it.
- **Other client use cases you'll reuse this for:**
  - **EVERY paid client workflow!** Selling "zero silent failures with instant error alerts" is a huge differentiator over cheap Zap builders.

---

## Solution B: How the Exact Same Problem Looks in Make.com

Comparing the exact same problem across both apps is the fastest way to see what Make offers and where it differs from n8n:

```mermaid
flowchart LR
    M1["1. Gmail Watch Emails"] --> M2["2. Iterator (Attachments)"]
    M2 --> M3["3. OpenAI / Gemini (JSON Mode)"]
    M3 --> M4["4. JSON Parse JSON"]
    M4 --> M5["5. Data Store Search (Dedupe)"]
    M5 --> M6["6. Router + Filters"]
    M6 -->|Auto| M7A["7a. Google Sheets Add Row"]
    M6 -->|Review| M7B["7b. Google Sheets Add Row -> Slack/Telegram"]
```

| Concept | In n8n | In Make.com | Key Difference to Remember |
| :--- | :--- | :--- | :--- |
| **Looping attachments** | Automatic per item (or `Split Out`) | **`Iterator` module** | Make charges **1 operation per module per attachment**. |
| **Forcing JSON from AI** | `Structured Output Parser` sub-node | OpenAI JSON mode + **`JSON → Parse JSON`** module | In Make you define a *Data Structure* so downstream pills appear cleanly. |
| **Deduplication** | NocoDB / Postgres / Google Sheets | Built-in **`Make Data Store`** (super handy!) | Make's built-in Data Store requires zero external DB setup for clients! |
| **Decision branching** | `IF` / `Switch` + `Code` node | **`Router` + Filters** (inline formulas on arrows) | Make has no free JS Code node on the Free plan — you write Excel-like formulas (`abs(subtotal + tax - total) <= 0.02`) directly inside Filters/Set Variable modules. |
| **Error handling** | Global `Error Trigger` workflow | Right-click any module → **`Add error handler`** (`Break`, `Resume`, `Ignore`) | Make's **`Break`** directive is awesome: it automatically pauses and retries failed API calls later! |

---

## Your Self-Paced Replication Checklist (Zero Pressure)
1. Open `http://10.0.100.5:15678` (create your local owner account) and `http://10.0.100.5:18080` (create a `receipts` table in NocoDB with columns: `vendor`, `invoice_number`, `invoice_date`, `subtotal`, `tax`, `total`, `confidence_score`, `dedupe_key`, `status`, `reason`).
2. Build **Steps 1 → 3 first** (`Form Trigger` → `Basic LLM Chain + Structured Output` → `Code` node) and upload one real receipt photo or PDF from your phone/computer. Look at the JSON output in the UI!
3. Add **Steps 4 → 7** (`NocoDB` + `IF` + `Switch` + `Telegram`) and test:
   - Upload a small receipt twice (watch Step 5 catch the duplicate!).
   - Upload a receipt > \$200 or a blurry photo (watch Step 6 route it to `REVIEW`!).
4. Paste any error or screenshot back to me anytime — we'll debug it live together.
5. Once it works, click **`...` → Download** in n8n and save the credential-free JSON into `workflows/01-receipt-ocr-approval/n8n/` — that's **Portfolio Piece #1** done!
