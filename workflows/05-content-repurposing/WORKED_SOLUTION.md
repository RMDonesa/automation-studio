# Case 05 Worked Solution: AI Content Repurposing Pipeline (1 Source → Multi-Channel Kit)

> **Client Brief:** *"Whenever I drop a YouTube transcript or blog draft into a Google Drive folder (or Notion database), automatically generate a LinkedIn post, an X thread, and a short newsletter blurb in our brand voice, save all three in a review tracker, and notify me — never auto-publish without my approval."*

---

## Platform & Cost Comparison (What to Tell a Client — 60 Source Docs/Month)

| Platform | Billing Mechanism | Est. Monthly Cost (60 Docs) | Pros | Cons | Handover Ease |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Make.com** ⭐ | Per Credit (~10 ops/doc) | **\$0 (Free tier!)** or **\$9/mo** (+ ~\$2 LLM) | Super visual parallel Router (LinkedIn / X / Newsletter side by side); 1-click Google Drive & Notion OAuth. | Prompt tuning across 3 separate modules needs clean naming. | Export Blueprint `.json` |
| **Gumloop** | AI Credits | **~\$37/mo** (20k credits) | Built natively for AI + YouTube transcript scraping + PDF reading + team seats without managing API keys. | No free tier; overkill if client only runs 60 docs/month. | Share Gumloop flow link |
| **n8n (Self-Hosted / Cloud)** | Per Execution | **\$0 (VPS)** or **€20/mo** (+ LLM) | Can scrape YouTube URLs directly via HTTP/Apify, run 3 parallel LLM chains, and **Merge** outputs cleanly into 1 row. | Google Drive/Notion OAuth takes 10 min setup on self-hosted. | Export `.json` |
| **Zapier** | Per Task (~7 tasks/doc) | **~\$20/mo** (750 tasks) | Easy 1-click Notion/Drive/Buffer connectors for solo creators. | No true parallel merge back into 1 row without sequential chaining. | Share Zap template |
| **Airtable Automations** *(Native)* | Included in Airtable | **\$0 extra** (if on Team+ with AI) | If the client already manages their content calendar in Airtable, Airtable AI fields can generate all 3 columns natively! | Less flexible prompt chaining & cross-app triggers. | Native inside client's Base |

**Freelancer Recommendation:** Check if they already live in **Airtable/Notion AI** first. Otherwise, **Make.com** (fits inside their Free or \$9 Core plan!) is the easiest visual handover for solo founders and marketing teams. Pitch **Gumloop** to content agencies needing heavy web/YouTube scraping, or **n8n** if tying into a larger ops stack.

---

## Solution A: Step-by-Step in Make.com (or n8n — Identical Parallel Pattern!)

```mermaid
flowchart LR
    C1["1. Google Drive Watch Files"] --> C2["2. Download / Extract Text"]
    C2 --> C3["3. AI Step: Core Takeaways + Hook Angles"]
    C3 --> C4["4. Router (3 Parallel Branches)"]
    C4 -->|Branch 1| B1["4a. AI: LinkedIn Post"]
    C4 -->|Branch 2| B2["4b. AI: X / Twitter Thread"]
    C4 -->|Branch 3| B3["4c. AI: Email Newsletter"]
    B1 --> C5["5. Save to Notion / Sheets (Status = Ready for Review)"]
    B2 --> C5
    B3 --> C5
    C5 --> C6["6. Slack / Telegram Ping with Review Link"]
```

### Step 1 & 2 — Source Capture: `Google Drive → Watch Files in a Folder` + `Download a File` (or `Google Docs → Get Content`)
- **What it does simply:** Detects every new doc/transcript dropped into a `/Content-Inbox` folder and reads its plain text.
- **Pro tip:** Using **Google Docs (`Get Content of a Document`)** avoids messy `.docx`/PDF parsing altogether — tell clients to paste transcripts into a Google Doc inside that folder!
- **Other client use cases:** Processing recorded Zoom/Fireflies meeting transcripts into action items, ingesting new SOPs into a RAG bot (Case 03).

### Step 3 — Two-Stage Prompting Secret: `OpenAI / Claude / Gemini` ("Extract Brief First")
- **What it does simply:** Instead of asking AI to write 3 posts straight from a messy 5,000-word transcript (which creates generic fluff!), Step 3 extracts **1 structured JSON brief**: `{ main_thesis, 3_strong_hooks, key_stats[], quotable_lines[], cta }`.
- **Why freelancers love this trick:** Your outputs immediately look 10× more human than amateur 1-prompt Zapier bots — clients happily pay \$1,000+ for this quality difference!
- **Other client use cases:** Turning raw sales call transcripts into CRM notes + follow-up emails + coaching scores.

### Step 4 — Parallel Generation: `Router` (Make) / Parallel Branches + `Merge` (n8n)
- **What it does simply:** Feeds the clean Step 3 brief into 3 specialized prompts (each tuned to platform constraints: LinkedIn storytelling < 1,200 chars; X 5-tweet punchy thread; 200-word newsletter blurb) — OR even cheaper: ask **1 single LLM call with Structured JSON Output** (`{ linkedin_post, x_thread, newsletter_blurb }`) to cut AI costs and Make credits by 66%!
- **Compare both patterns:**
  - *Single JSON LLM call:* Cheapest & fastest (1 credit/node), great when outputs are short.
  - *3 separate chained prompts:* Higher writing quality when each channel has complex brand-voice examples.

### Step 5 & 6 — Human-in-the-Loop Review: `Notion` / `Google Sheets` / `NocoDB` (`Create Row`) + `Slack / Telegram`
- **What it does simply:** Writes all 3 drafts into one review row (`Status = Needs Review`) and pings the founder with the direct link. *(Bonus v2: a second tiny workflow triggers when the client changes `Status` from `Needs Review` → `Approved` and schedules it via Buffer/LinkedIn API!)*
- **Other client use cases:** Approval queues for AI blog articles, ad copy variations, and product descriptions for Shopify stores.

---

## How the Same Problem Looks in Gumloop & n8n
- **Gumloop:** Drag `YouTube Transcript Scraper` (just paste a URL!) → connect to 3 `Ask AI` nodes in parallel (Claude Sonnet writes the best marketing copy!) → `Google Sheets Writer` → `Slack Sender`. Zero OAuth headaches, built-in scraping.
- **n8n:** `Google Drive Trigger` → `Google Docs (Get)` → `Basic LLM Chain` (with `Structured Output Parser` returning `{ linkedin, x_thread, newsletter }`) → `NocoDB / Notion Create Row` → `Telegram Send Message`.

---

## Replication & Handover Checklist
1. Build this in **Make.com** (or `ai-n8n`) using a Google Drive `/Content-Inbox` folder and a Google Sheet / NocoDB table (`title`, `linkedin_post`, `x_thread`, `newsletter_blurb`, `status`).
2. Drop a real 300-word technical note (e.g., one of your builds from `rmdonesa.com/automation/`) into the folder and inspect the quality difference between a 1-shot prompt vs the 2-stage "Brief → Brand Voice" prompt!
3. **Client Handover:** Export clean Blueprint/JSON + include a **Brand Voice Prompt Card** (a separate Google Doc or NocoDB cell the workflow reads dynamically, so the client can tweak their tone anytime without opening Make/n8n!).
