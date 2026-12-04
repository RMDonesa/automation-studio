# Case 10 Worked Solution: Instagram / Facebook Comment-to-DM Lead Funnel & CRM Sync

> **Client Brief:** *"We run Instagram Reels and Facebook Ads telling people to comment 'GUIDE' to get our free checklist. Automatically DM them immediately, ask 2 quick qualifying questions (email + main goal), deliver the PDF link, tag/sync their lead details into our CRM (GoHighLevel or Airtable/Sheets), and alert our sales rep if they pick our high-ticket option."*

---

## Platform & Cost Comparison (What to Tell a Client — 1,000 DM Leads/Month)

| Platform Stack | Billing Mechanism | Est. Monthly Cost | Pros | Cons | Handover Ease |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **ManyChat + Make / n8n / GHL** ⭐ | ManyChat contact tier (~\$15–\$45/mo) + Make/n8n (\$0–\$9) | **~\$25–\$55/mo** | **Gold standard for IG/FB comment-to-DM.** Meta-approved (won't get the client's IG banned!), slick quick-reply buttons, native comment reply + instant DM! | Contact-tier pricing jumps if a Reel goes viral (50k+ contacts = \$199+/mo). Not a full CRM. | Share ManyChat Template link + Blueprint/JSON |
| **GoHighLevel Native Social DM** | Included in GHL (\$97+) | **\$0 extra** (if already on GHL!) | Zero extra subscription — GHL natively supports `Instagram Comment(s) on a Post` + `Reply in Comments` + `Instagram Interactive Messenger`! | Less polished visual DM builder & fewer growth widgets than ManyChat. | Native GHL Snapshot |
| **n8n / Make Alone (Meta Graph API)** | Server / Credits only | **\$0–\$9/mo** | Lowest software cost if you build raw Meta webhooks. | **Painful Meta App Review** + token management + strict 24-hour messaging window rules — almost never worth DIY for a client! | Complex Meta App setup |

**Freelancer Recommendation:** If the client **already pays for GoHighLevel**, check GHL's native Instagram/Facebook Comment trigger first (saves them a ManyChat bill!). For creators, coaches, and e-commerce brands without GHL (or wanting slick interactive DM funnels), **ManyChat (frontend DM) → Webhook → n8n / Make / GHL (backend CRM + AI)** is the industry-standard hybrid.

---

## Solution A: Step-by-Step Hybrid (ManyChat Frontend + n8n/Make Backend)

```mermaid
flowchart LR
    D1["1. ManyChat Trigger: IG/FB Post Comment ('GUIDE')"] --> D2["2. ManyChat: Public Comment Reply + Instant DM"]
    D2 --> D3["3. ManyChat User Input: Capture Email + Goal Button"]
    D3 --> D4["4. ManyChat External Request (POST Webhook -> n8n / Make)"]
    D4 --> D5["5. n8n / Make: AI Personalize + Upsert CRM (GHL / Sheets)"]
    D5 --> D6["6. If High-Ticket Goal -> Instant Sales Rep Alert + Booking Link"]
```

### Step 1 — Trigger (Inside ManyChat): `User Comments on your Post or Reel`
- **What it does simply:** Watches a specific Reel/Post (or *any* post) for keywords like `GUIDE`, `INFO`, or `AUTOMATE`.
- **Key UI settings:** Select **Specific Post** (or Any Post) → Keyword contains `GUIDE` → toggle **`Public Auto-Response in Comments: ON`** with 3 rotated replies (*"Sent to your DMs!"*, *"Check your inbox!"*, *"Just messaged you!"* — rotating replies keeps Instagram's spam filters happy AND boosts post engagement!).
- **Other client use cases:** Live webinar sign-ups from Reels, giveaway entries, discount code delivery for Shopify stores, real estate listing info requests.

### Step 2 & 3 — Interactive DM Capture (Inside ManyChat): `Instagram Message` + `Data Collection (User Input)`
- **What it does simply:** Sends an instant DM with a quick-reply button (*"Tap below so I can send your guide!"*), then captures their **Email** (Reply Type: `Email` — ManyChat automatically validates that it's a real email format!) and **Main Goal** (Quick Reply buttons: `DIY Templates` vs `Done-For-You Agency`).
- **Critical Meta Rule (Memorize This!):** Meta only lets you send promotional DMs within **24 hours** of the user's last interaction. Asking for their **email/phone inside the first 2 messages** moves them off Instagram into your client's owned CRM!

### Step 4 — The Bridge (Inside ManyChat): `Actions → External Request` (Webhook POST)
- **What it does simply:** Sends a clean JSON payload `{ first_name, ig_handle, email, goal, lead_source: "ig-reel-guide" }` straight to your **n8n** (or **Make**) Webhook URL!
- **Key UI settings:** Request Type: `POST`, Request URL: your n8n/Make webhook, Body: map ManyChat Custom User Fields (`{{ email }}`, `{{ goal }}`).
- **Why freelancers pair ManyChat with n8n/Make:** ManyChat is amazing at social DMs, but weak at complex CRM routing, AI enrichment, or database logic. One External Request unlocks your entire n8n/Make/GHL backend!

### Step 5 & 6 — Backend Routing (Inside n8n or Make): `Webhook` → CRM Upsert + AI/Alert
- **What it does simply:**
  1. Upserts the contact into **GoHighLevel** (or **NocoDB / Airtable / HubSpot / MailerLite**) with tag `source:ig-dm` and `goal:{{ $json.goal }}`.
  2. Emails the PDF guide automatically (backup in case they lose the DM!).
  3. If `goal == "Done-For-You Agency"`, fires an instant **Telegram / Slack alert** to the sales closer with their IG profile link (`https://instagram.com/{{ $json.ig_handle }}`) so a human can jump into the DM thread while the lead is hot!

---

## How the Same Problem Looks in Pure GoHighLevel (Zero ManyChat Cost!)
1. Connect the client's Instagram Business & Facebook Page under **Settings → Integrations**.
2. Create a GHL Workflow:
   - **Trigger:** `Instagram - Comment(s) on a Post` → Keyword: `GUIDE`.
   - **Action 1:** `Respond on Comment` (*"Just sent it to your DMs!"*).
   - **Action 2:** `Instagram Interactive Messenger` (Reply Type: `Reply to Comment via DM`) with Quick Reply buttons.
   - **Action 3:** `Wait for Contact Reply` → Branch by button clicked → `Create Opportunity` + `Internal Notification`.

---

## Replication & Handover Checklist
1. You can test the backend half **right now** on `http://10.0.100.5:15678` (Webhook → NocoDB + Telegram) using a mock JSON payload simulating ManyChat's External Request!
2. When ready to test live IG/FB triggers, connect a test Instagram Business page to **ManyChat Free** (up to 25 contacts free, though External Request requires Pro ~\$15/mo — OR test the native IG comment trigger inside your GHL trial!).
3. **Client Handover:** Click **Share Template** inside ManyChat (generates a 1-click install link for the client's ManyChat account!) + provide the clean n8n `.json` / Make Blueprint and a 1-page guide on swapping the Reel post link.
