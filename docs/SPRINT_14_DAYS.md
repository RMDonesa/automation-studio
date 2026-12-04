# 14-Day Pro Systems-Engineer Sprint

Calibrated for an engineer who already builds Docker/Flask/REST/webhook/debounce systems (`rmdonesa.com/automation`). Zero beginner filler — every block ships a tested workflow to Git.

## Days 1–2: Lab Live + n8n-MCP + Workshop 1 (Receipt OCR & HITL)
- [x] Deploy `infra/deploy-unraid.sh core` on Unraid (`10.0.100.5`, `/mnt/cache_drive/appdata/ai-lab/`)
- [ ] Add Cloudflare Tunnel routes (`n8n-lab.rmdonesa.com` -> `10.0.100.5:15678`, `db-demo.rmdonesa.com` -> `10.0.100.5:18080`) + Access OTP (Bypass `/webhook/*`)
- [ ] Wire `n8n-mcp` into Claude Code & Antigravity
- [ ] Build `workflows/01-receipt-ocr-approval` in n8n (SHA-256 dedupe, Vision/LLM JSON schema, threshold rules, NocoDB write, Telegram Approve/Reject HITL)
- [ ] Pass all 3 fixtures via `./workflows/01-receipt-ocr-approval/tests/fire-webhook.sh` and export credential-free JSON

## Days 3–4: AI Agents, Email Copilot & RAG Support (Workshops 4 & 3)
- [ ] **Day 3 — Workshop 4:** Gmail pre-filter -> LLM classifier -> labels + Gmail **Drafts** + Telegram executive digest; route billing receipts into Workshop 1
- [ ] **Day 4 — Workshop 3:** Enable `--profile chatwoot` on Unraid; build Qdrant doc ingestion pipeline + RAG Support & Booking Bot with Postgres `human_takeover` kill-switch
- [ ] Break-test: prompt injection, out-of-KB refusal, doc update re-index, human escalation silence

## Days 5–7: GoHighLevel Sandbox + Hybrid Flagship (Workshop 2)
- [ ] Provision free GHL Developer Sandbox (`developers.gohighlevel.com` -> Testing -> Create App Test Account) + scoped PIT token
- [ ] Wire GHL MCP to sandbox
- [ ] Build `workflows/02-lead-triage-ghl` (Webhook -> website scrape -> LLM Hot/Warm/Cold -> GHL API v2 upsert + custom fields + pipeline stage + loop-guard tag + instant alert)
- [ ] Add CRM-agnostic sub-workflow adapter (GHL vs NocoDB)
- [ ] Pass all 3 fixtures via `./workflows/02-lead-triage-ghl/tests/fire-webhook.sh` with zero duplicate contacts on replay

## Days 8–10: GHL Reactivation, Voice AI & Snapshots (Workshop 5)
- [ ] Build `workflows/05-ghl-reactivation-voice`: batched cold-lead reactivation (quiet hours + rate limits), two-way AI objection handler & calendar booker, instant `STOP`/DND opt-out kill-switch
- [ ] Optional: connect Retell AI / Vapi free dev credits to n8n calendar webhook
- [ ] Optional (Day 9): timed 14-day GHL Agency trial to package 1 reusable GHL Snapshot
- [ ] Update `.agents/skills/ghl-architect/SKILL.md` with real API quirks discovered

## Days 11–12: Cross-Platform Make.com + Zapier Cost-Killer (Workshop 6)
- [ ] Rebuild Workshop 1 (Receipt OCR -> Sheets/NocoDB -> Slack/Telegram) in Make.com free tier (Iterators, Aggregators, Routers, Error Directives)
- [ ] Update `.agents/skills/make-architect/SKILL.md`
- [ ] Build `workflows/06-zapier-migration-monitor`: 5,000-order/mo cost & reliability benchmark (Zapier vs Make vs Self-Hosted n8n) + global n8n Error Trigger -> Telegram + NocoDB incident log + Claude `n8n-mcp` fix runbook

## Days 13–14: Interactive Portfolio Hub & Starter Offers
- [ ] Publish 4 ROI case studies (`CASE_STUDY.md`) using `.agents/skills/portfolio-packager/SKILL.md`
- [ ] Add live interactive demos to `rmdonesa-website` (matching `rmdonesa.com/automation/` style) backed by your Unraid lab
- [ ] Finalize 3 fixed-price starter offers (Zapier Cost-Killer Migration, Sub-60s GHL AI Lead Router, AI Receipt/Invoice Pipeline)
