# Workshop 03 — Omnichannel RAG AI Support & Booking Bot with Human Handover

- **Sprint Target:** Day 4 (enable `--profile chatwoot` on Unraid)
- **Skills to Read First:** `using-n8n-mcp-skills` -> `n8n-agents`, `n8n-error-handling`

## Scope
1. **Ingestion Sub-Workflow:** Watch Google Drive/folder docs -> chunk with `doc_id` metadata -> delete stale vectors -> upsert into Unraid **Qdrant**.
2. **Live Agent Workflow:** Chatwoot / Telegram webhook -> Postgres `human_takeover` kill-switch check -> n8n AI Agent (tools: `search_kb`, `check_calendar`, `book_slot`, `escalate_to_human`) + Postgres memory keyed by `conversation_id`.
3. **Break-Tests:** Prompt injection attempt, question outside KB (must refuse to hallucinate), angry customer escalation (bot silences itself & alerts Telegram + assigns Chatwoot agent).
