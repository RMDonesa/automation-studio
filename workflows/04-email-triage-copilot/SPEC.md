# Workshop 04 — AI Email Triage & Draft Copilot

- **Sprint Target:** Day 3
- **Skills to Read First:** `using-n8n-mcp-skills` -> `n8n-agents`, `n8n-subworkflows`

## Scope
1. **Trigger:** Dedicated test Gmail account -> deterministic pre-filter (skip bounces, own sent, no-reply alerts) to burn 0 LLM tokens on junk.
2. **Classifier:** Categorize into `Urgent_Client`, `Sales_Lead`, `Support_Question`, `Billing_Receipt` (chains directly into Workshop 01!), or `Noise`.
3. **High-Trust Action:** Apply Gmail label + save context-aware reply as a **Gmail Draft** in the exact `threadId` (never blind-send) + daily 08:00 Telegram executive digest.
