# Case 04 Worked Solution: Multi-Item E-Commerce Order Processor & Inventory Sync

> **Client Brief:** *"When a new order arrives via webhook (with 3–15 line items), split each item, check/update stock in Airtable/Sheets, generate a clean consolidated packing summary for Slack (1 message per order, NOT 15!), prevent duplicate orders, and retry gracefully if the spreadsheet API rate-limits."*

---

## Platform & Cost Comparison (What to Tell a Client — 2,000 Orders/Mo, Avg 5 Items Each)

Look closely at the **loop multiplier** — this is the #1 lesson every freelancer needs to show clients:

| Platform | Billing Mechanism | Usage for 2k Orders × 5 Items | Est. Monthly Cost | Pros | Cons |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Make.com** ⭐ (Learn Make Here!) | Per Credit (loops multiply!) | ~2k × (3 base + 5 items × 2) = **~26,000 credits** | **~\$25–\$40/mo** | Best visual **Iterator → Aggregator** flow, built-in **Data Store**, 1-click **`Break`** auto-retry on rate limits. | Credits scale linearly with item count per order. |
| **n8n (Self-Hosted / Cloud)** | Per Execution (**loops = 1 run!**) | **2,000 executions** | **\$0 (VPS) or €20/mo** | Loops do **NOT** multiply your bill! `Split Out` + `Aggregate` + native retry-on-fail. | Slightly more technical UI for non-dev store owners. |
| **Zapier** | Per Task (Looping by Zapier multiplies!) | ~2k × (1 + 5 × 2) = **~22,000 tasks** | **~\$250–\$350/mo** | Huge Shopify/WooCommerce app catalog. | Looping is notoriously expensive and awkward to re-aggregate into 1 Slack message! |
| **Activepieces** | Self-hosted \$0 / Cloud per run | **2,000 runs** | **\$0 (VPS) or \$20/mo** | MIT open-source, simpler UI than n8n, flat per-run billing. | Smaller e-com connector catalog than Make/Zapier. |
| **Shopify Flow** *(Native)* | Included in Shopify | **Unlimited** | **\$0 extra** | If the store is on Shopify and only needs internal tagging/inventory alerts, don't buy middleware! | Cannot easily sync custom external Airtable/ERP schemas. |

**Freelancer Recommendation:** Recommend **Make.com** for SMB stores under ~1,500 orders/mo who want a visual cloud tool they can inspect themselves. Recommend **n8n** the moment order/item volume crosses 2,000+/mo (saves \$200+/mo vs Zapier!). Always check **Shopify Flow** first if they only need native Shopify actions.

---

## Solution A: Step-by-Step in Make.com (Master Make's Core Mechanics!)

```mermaid
flowchart LR
    M1["1. Custom Webhook"] --> M2["2. Data Store Search (Dedupe)"]
    M2 -->|Filter: Not Found| M3["3. Data Store Add (order_id)"]
    M3 --> M4["4. Flow Control: Iterator (line_items)"]
    M4 --> M5["5. Google Sheets / Airtable Update (+ Break Error Handler)"]
    M5 --> M6["6. Text Aggregator (1 Summary per Order)"]
    M6 --> M7["7. Slack / Telegram Send 1 Packing Message"]
```

### Step 1 — Trigger: `Webhooks → Custom Webhook`
- **What it does simply:** Gives you an instant URL (`hook.make.com/...`). Whenever Shopify, WooCommerce, Stripe, or a form POSTs an order JSON, the scenario fires in < 1 second with **zero wasted polling credits**.
- **Key UI settings:** Click **Add** → name it `Order Intake` → click **Re-determine data structure** → send one sample order JSON via `curl` or Postman so Make learns every field (`order_id`, `customer`, `line_items[]`).
- **Other client use cases:** Catching Typeform/Tally leads, Stripe payment succeeded events, GoHighLevel outbound webhooks (Case 07).

### Step 2 & 3 — Built-In Dedupe: `Data Store → Search Records` + Filter + `Add/Replace Record`
- **What it does simply:** Make includes its own mini-database (**Data Store**) so you don't need Postgres or Airtable just to prevent duplicate webhooks! Search for `order_id`; add a Filter on the arrow (`Total number of bundles == 0`) so replays stop cleanly.
- **Other client use cases:** Storing OAuth tokens, caching lookup tables (vendor → owner email), tracking processed invoice IDs (Case 01).

### Step 4 — Unpack the Array: `Flow Control → Iterator`
- **What it does simply:** Takes an array like `line_items: [Shirt, Hat, Mug]` (1 bundle) and splits it into **3 separate bundles** so the next module runs once per item.
- **Key UI settings:** Array field: map `{{ 1.line_items }}`.
- **Other client use cases:** Looping through multiple email attachments (Case 01), processing bulk CSV rows, updating multiple Airtable records from a multi-select form.

### Step 5 — Inventory Update + Resilience: `Google Sheets / Airtable` + **`Break` Error Handler**
- **What it does simply:** Looks up each item's `sku` and subtracts `qty` from stock.
- **Crucial Make UI trick:** Right-click this module → **Add error handler** → choose **`Break`**! Set *Number of attempts: 3*, *Interval: 5 minutes*. If Google Sheets throws a `429 Rate Limit` error, Make **pauses just that failed run and automatically retries it** instead of dropping the order!
- **Other client use cases:** Any flaky third-party API (HubSpot, QuickBooks, OpenAI `429`, Shopify rate limits).

### Step 6 — Re-Pack Into 1 Message: `Tools → Text Aggregator`
- **What it does simply:** The exact opposite of an Iterator! Collects all 5 looped items back into **one single formatted text block** so Slack gets 1 clean packing slip instead of 5 noisy pings (and saves 4 Slack credits!).
- **Key UI settings:**
  - **Source Module:** Select **`Iterator`** (Step 4 — critical!).
  - **Row separator:** `New row`.
  - **Text:** `- {{ 4.sku }} x{{ 4.qty }} ({{ 4.name }})`
- **Other client use cases:** Building 1 HTML invoice email from multiple line items, compiling 1 daily digest from 20 Airtable rows.

### Step 7 — Final Dispatch: `Slack` (or `Telegram`) + `Webhook Response`
- **What it does simply:** Sends 1 neat packing slip to `#warehouse` and replies `HTTP 200 OK` to the webhook caller.

---

## How the Exact Same Puzzle Looks in n8n & Zapier
- **n8n:** `Webhook` → `NocoDB Get` (dedupe) → **`Split Out`** (field: `line_items`) → `Airtable/NocoDB Update` (enable **Settings → Retry On Fail: 3 tries, 5000ms wait**) → **`Aggregate`** (merges items back into 1 item!) → `Slack/Telegram` → `Respond to Webhook`. **Exact same concept, but counts as only 1 execution instead of 13 credits!**
- **Zapier:** `Webhooks by Zapier` → `Storage by Zapier` → `Looping by Zapier` → `Google Sheets Update` (note: Zapier has **no clean native Aggregator** after a loop — you usually have to run a `Code by Zapier` Python/JS step to format the summary *before* or instead of looping!).

---

## Replication & Handover Checklist
1. Open a free **Make.com** account (no card needed) and build Steps 1–7 using a Google Sheet (`sku`, `name`, `stock`) and Telegram/Slack.
2. Fire a test order JSON with 4 line items via `curl` twice → verify stock deducts once, second call stops at the Filter, and you receive **exactly 1** consolidated message!
3. **Client Handover:** Click `...` → **Export Blueprint** (saves a clean `.json` with zero passwords). Client imports Blueprint into their Make account and clicks "Add connection" on their Sheets + Slack modules.
