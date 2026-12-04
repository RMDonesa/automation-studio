# Case 08 Worked Solution: Cold Lead Database Reactivation & AI SMS/Voice Appointment Setter

> **Client Brief:** *"We have 1,500 old leads sitting dead in GoHighLevel. Slowly re-engage 20/day during business hours with personalized check-ins, let AI handle replies and book calendar slots, immediately enable Do-Not-Disturb if anyone replies STOP, and optionally let an AI Voice Agent handle missed/outbound calls."*

---

## Platform & Cost Comparison (What to Tell a Client — 1,500 Old Leads)

| Platform Stack | Billing Mechanism | Est. Monthly Cost | Pros | Cons | Handover Ease |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **GHL + n8n (SMS/Chat)** ⭐ | GHL (\$97+) + SMS (~\$15–\$30) + n8n (\$0–€20) | **~\$120–\$150/mo** (+ ~\$3 LLM) | Full control over quiet hours, daily drip throttling (protects phone number reputation!), custom AI objection handling, & strict `STOP`/DND guard. | Requires wiring 1 outbound webhook from GHL to n8n. | n8n `.json` + 2 GHL Workflows |
| **GHL + Retell AI / Vapi (Voice AI)** | GHL (\$97+) + Voice (~**\$0.07–\$0.31/min**) + \$2/mo number | **\$150–\$300/mo** (depends on talk minutes) | Insanely high-ticket agency offer (\$1.5k–\$5k setup + retainer); human-like phone conversations that book live calendar slots mid-call! | Per-minute billing adds up on long calls; requires careful outbound telemarketing law (TCPA/DNC) compliance! | Retell/Vapi agent + webhook `.json` |
| **GHL Native Voice AI + Conversation AI** | Flat GHL (\$97+) + GHL usage | **~\$130–\$220/mo** | Zero external middleware — easiest for simple inbound receptionist & basic calendar booking. | Less flexible prompt/CRM branching than Retell/Vapi + n8n. | Native GHL Snapshot |
| **Make.com + GHL** | Make credits (~6/msg) + GHL | **~\$125–\$150/mo** | Easy visual alternative to n8n if client prefers cloud-only. | Slightly clunkier for stateful multi-turn conversation memory than n8n Postgres Memory. | Blueprint `.json` |

**Freelancer Recommendation:** Pitch **Database Reactivation** as your easiest "pays for itself in Week 1" offer — reviving just 3–5 dead leads into booked calls easily covers your \$1,500 setup fee! Start clients on **SMS/WhatsApp reactivation (GHL + n8n)** first, then upsell **Inbound After-Hours AI Voice Receptionist (Retell AI / Vapi + GHL)** (inbound calls avoid strict outbound robocall regulations!).

---

## Solution A: Step-by-Step Hybrid (GHL + n8n + Optional Retell/Vapi)

Split into **2 clean workflows** so outreach throttling never collides with live replies:

### Workflow 1 — Safe Batched Outreach (`Schedule Trigger` → GHL)
```mermaid
flowchart LR
    B1["1. Schedule Trigger (Mon-Fri 10:00 AM Only)"] --> B2["2. GHL API: Get Contacts (Tag = cold-90-days, Limit = 20)"]
    B2 --> B3["3. Filter: DND == false"]
    B3 --> B4["4. AI: Personalized 1-Sentence Check-in"]
    B4 --> B5["5. GHL API: Send SMS + Swap Tag (cold -> reactivated-sent)"]
```
- **Why Limit = 20/day + Mon–Fri 10 AM?** Blasting 1,500 SMS at once gets the client's phone number **carrier-blocked as spam** within 5 minutes! Throttling 20/day during local business hours protects deliverability and spreads replies evenly for the sales team.
- **Other client use cases:** Dripping cold B2B emails safely, sending monthly client check-ins, phased customer migration notices.

### Workflow 2 — Two-Way Reply Loop + Mandatory Opt-Out Guard
```mermaid
flowchart LR
    R1["1. Webhook (GHL Customer Replied)"] --> R2["2. Code/IF: STOP / Unsubscribe Check (Deterministic!)"]
    R2 -->|Opt-Out Detected| DND["3a. GHL API: Set DND = true + Tag opted-out -> STOP!"]
    R2 -->|Normal Reply| R3["3b. n8n AI Agent (Memory + GHL Calendar Tool + Human Escalate)"]
    R3 --> R4["4. GHL API: Send Reply SMS / Book Slot"]
```

### Step 2 (Workflow 2) — Non-Negotiable Compliance Gate: Deterministic `STOP` Check
- **What it does simply:** Checks the incoming text in a `Code` or `IF` node **before the AI ever runs** for keywords (`stop`, `unsubscribe`, `remove`, `wrong number`, `don't text`, `fuck off`).
- **If matched:** Immediately calls GHL API v2 (`PUT /contacts/{id}` with `{ "dnd": true }`), adds tag `opted-out`, and exits without sending another word. **Never rely on an LLM to respect opt-outs — always enforce compliance in deterministic logic!**
- **Other client use cases:** GDPR data deletion triggers, WhatsApp opt-out compliance, profanity/abuse auto-blocking in chatbots.

### Step 3b — Appointment Setter: `AI Agent` + GHL Calendar Tools
- **What it does simply:** Reads the lead's reply with full conversation history (`Session ID = contact_id`), answers simple questions concisely (SMS must stay under 160–240 chars — no essay replies!), offers 2 open slots from GHL Calendar (`GET /calendars/{id}/free-slots`), and books it (`POST /calendars/events/appointments`) once the lead confirms!

### Bonus Voice AI Extension (How Retell AI / Vapi Plugs Into This Exact Same n8n Backend!)
When a client asks *"Can we also do AI phone calls?"*, here is the exact mechanism so you're never intimidated by Voice AI:
1. Create an Agent in **Retell AI** or **Vapi** (pick a low-latency voice like Cartesia/ElevenLabs + `gpt-4o-mini` / `gemini-flash` for `< 800ms` response time).
2. Add **2 Custom Function Webhooks** inside Retell/Vapi pointing straight to your **n8n webhooks**:
   - `check_availability` → calls n8n → queries GHL Calendar free slots → returns JSON `"Tue 2pm or Wed 10am"`.
   - `book_appointment` → calls n8n → books GHL Calendar + upserts GHL Contact.
3. Configure **Post-Call Webhook** in Retell/Vapi → fires to n8n after the call hangs up → saves transcript + call summary + recording URL into GHL Contact Notes and pings Slack!
- **That's it!** Voice AI isn't magic — it's just a real-time speech wrapper calling the **exact same n8n webhooks** you already know how to build!

---

## Replication & Handover Checklist
1. In your GHL Sandbox, create 3 fake contacts tagged `cold-90-days` (and 1 with `dnd: true`).
2. Test Workflow 1 → verify the DND contact is skipped and only valid contacts move to `reactivated-sent`.
3. Test Workflow 2 by posting mock replies (`"Sure, what times do you have Thursday?"` and `"STOP texting me"`) → verify calendar slots return cleanly and `"STOP"` flips `dnd: true` with 0 AI tokens spent.
4. **Client Handover:** Export both n8n `.json` flows + GHL outbound webhook screenshot + 1-page Compliance & Quiet-Hours Policy signed off by the client.
