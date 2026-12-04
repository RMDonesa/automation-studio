# Case 06 Worked Solution: Local Business "Speed-to-Lead, Missed-Call Text-Back & Reviews" Snapshot

> **Client Brief:** *"We run a dental clinic / home-services business. When someone submits a web form or misses a phone call, text them back within 30 seconds, track them through a sales pipeline, send appointment reminders, and automatically ask for a Google Review 2 hours after their visit."*

---

## Platform & Cost Comparison (What to Tell a Local Business Client)

This is the classic **All-in-One CRM vs. Cobbled SaaS Stack** pitch that sells GoHighLevel instantly:

| Approach | Tools Required | Est. Monthly Cost | Pros | Cons | Handover Ease |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Pure GoHighLevel (GHL)** ⭐ | GHL Starter (\$97) + ~\$10–\$20 SMS usage | **~\$110/mo total** | **One login** for CRM, forms, calendars, phone/SMS, pipelines, & Google reviews; internal workflows cost **\$0 per run**; 1-click Snapshot cloning! | Steep initial UI learning curve; US/CA SMS requires A2P 10DLC registration. | Export/load **GHL Snapshot** |
| **HubSpot + Calendly + Zapier + Twilio** | 4 separate subscriptions | **~\$200–\$350+/mo** | Best-in-class enterprise CRM (HubSpot) if they already have a 20-person sales team. | 4 logins, 4 monthly bills, brittle Zapier glue, harder for a small clinic owner to manage. | Multiple accounts & Zaps |
| **n8n + Airtable + Cal.com + Twilio** | Self-hosted n8n + Twilio + Cal.com | **~\$35–\$60/mo** | Lowest recurring software cost; 100% custom logic. | No unified mobile app for the clinic receptionist to text leads back or drag deals in a pipeline! | Custom stack |

**Freelancer Recommendation:** For local service businesses (clinics, roofers, medspas, real estate, gyms) and marketing agencies, **Pure GoHighLevel** wins 9 times out of 10. **Never** add n8n or Make when GHL native workflows already handle 100% of the job cleanly!

---

## Solution A: Step-by-Step in GoHighLevel (Build as a Reusable Snapshot!)

```mermaid
flowchart LR
    G1["1. Setup: Pipeline + Custom Fields + Custom Values"] --> G2["2. Workflow A: Missed-Call Text-Back"]
    G1 --> G3["3. Workflow B: Form Speed-to-Lead + Follow-up"]
    G1 --> G4["4. Workflow C: Booking Reminders"]
    G1 --> G5["5. Workflow D: Post-Visit Google Review Request"]
```

### Step 1 — Portable Foundation: `Pipelines` + `Custom Values` (The Snapshot Secret!)
- **What it does simply:** Instead of hardcoding `"BrightSmile Dental"` or a booking link inside 12 SMS messages, you store them in **Settings → Custom Values** (`{{ custom_values.business_name }}`, `{{ custom_values.booking_link }}`, `{{ custom_values.google_review_link }}`).
- **Why this makes you money:** When you sell this exact Snapshot to Client #2 (a roofer) and Client #3 (a medspa), you load the Snapshot in 10 seconds and **only edit 4 Custom Values** — zero rewriting workflows!
- **Pipeline stages to create (`Opportunities → Pipelines`):** `New Lead` → `Contacted` → `Appointment Booked` → `Showed / Won` → `Lost`.
- **Other client use cases:** Multi-location franchises, marketing agencies onboarding 20 clients/month onto standardized sub-accounts.

### Step 2 — Workflow A: `Missed-Call Text-Back`
- **What it does simply:** When the business misses an incoming phone call, GHL texts the caller within 10 seconds so they don't immediately call the next competitor on Google!
- **Key UI settings (`Automation → Workflows → + Create`):**
  1. **Trigger:** `Call Status` → Filters: `Call Direction = Incoming` AND `Call Status = Busy / Voicemail / No-Answer`.
  2. **Action 1:** `Send SMS` → *"Hi! Sorry we missed your call at {{ custom_values.business_name }}. How can we help today? You can also grab a time here: {{ custom_values.booking_link }}"*.
  3. **Action 2:** `Create/Update Opportunity` → Pipeline: `Sales`, Stage: `New Lead`.
  4. **Action 3:** `Internal Notification` → ping the clinic receptionist via GHL Mobile App / SMS.
  5. **Workflow Settings:** Toggle **`Allow Re-entry: ON`** (so returning callers still get texted back on a future missed call!).
- **Other client use cases:** After-hours emergency routing for plumbers/HVAC, real estate listing hotline auto-responders.

### Step 3 — Workflow B: `Form Speed-to-Lead & 3-Day Chase`
- **What it does simply:** Replies to web/ad leads in under 30 seconds and follows up automatically until they reply or book — then **stops chasing immediately** so it never annoys someone who already responded!
- **Key UI settings:**
  1. **Trigger:** `Form Submitted` (or `Facebook Lead Form Submitted`).
  2. **Action 1:** `Create/Update Opportunity` → Stage: `New Lead`.
  3. **Action 2:** `Send SMS` + `Send Email` (instant confirmation + booking link).
  4. **Action 3:** `Wait` → `1 Day` (check **Window: Mon–Sat 09:00–18:00** so you never text at 2 AM!).
  5. **Action 4:** `Send SMS` (friendly Day 1 check-in) → `Wait 2 Days` → `Send Email` (final bump).
  6. **CRITICAL Setting (`Settings` tab):** Toggle **`Stop on Response: ON`**! The second the lead texts/emails back, GHL automatically halts the remaining follow-ups!
- **Other client use cases:** SaaS trial onboarding drips, quote/estimate follow-ups, webinar registration reminders.

### Step 4 — Workflow C: `Appointment Confirmations & No-Show Recovery`
- **What it does simply:** Moves the deal to `Appointment Booked`, sends 24-hour and 1-hour reminders (cutting no-shows by 30–50%), and triggers a re-booking text if staff marks them `No-Show`.
- **Key UI settings:**
  1. **Trigger:** `Customer Booked Appointment` → Calendar: `Consultation`.
  2. **Actions:** `Update Opportunity` (`Appointment Booked`) → `Send Confirmation SMS/Email` → `Wait (Event/Appointment Time: 24 hours before)` → `Send SMS Reminder` → `Wait (1 hour before)` → `Send SMS Reminder`.

### Step 5 — Workflow D: `Automated Google Review Engine`
- **What it does simply:** Two hours after the customer visits, asks for a quick Google Review (boosting local SEO!).
- **Key UI settings:**
  1. **Trigger:** `Pipeline Stage Changed` → Stage: `Showed / Won` (or `Tag Added: review-send`).
  2. **Actions:** `Wait 2 Hours` → `Send Review Request` (or `Send SMS` with `{{ custom_values.google_review_link }}`).

---

## Replication & Clean Handover Checklist
1. Open your free **GHL Marketplace Developer Sandbox** (`developers.gohighlevel.com` → Testing → Create App Test Account) — or a timed 14-day GHL trial when ready to test Snapshots.
2. Create the Pipeline, 3 Custom Values, and Workflows A–D. Test Workflow B with your own test contact and reply to confirm **`Stop on Response`** halts the wait step!
3. **Client Handover:** Load your Snapshot into the client's GHL sub-account → fill in their 4 Custom Values → walk their receptionist through the GHL mobile app Conversations & Opportunities tabs (5-min Loom video).
