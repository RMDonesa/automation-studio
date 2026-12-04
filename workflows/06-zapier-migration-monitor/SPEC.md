# Workshop 06 — "Zapier Cost-Killer" Migration & Self-Healing Ops Monitor

- **Sprint Target:** Days 11–12
- **Skills to Read First:** `.agents/skills/make-architect/SKILL.md`, `using-n8n-mcp-skills` -> `n8n-error-handling`

## Scope
1. **Migration Benchmark:** Implement the same 8-step order-processing workflow (with a 10-item line-item loop) in Zapier, Make.com, and self-hosted n8n. Document exact task/op math and monthly SaaS savings at 5,000 orders/month.
2. **Global Ops Monitor:** One shared n8n Error Trigger workflow wired across Workshops 01–05 -> formats workflow name, failed node, error payload, and execution link -> sends Telegram alert + logs incident row in NocoDB.
3. **MCP Fix Runbook:** Document the 3-step Claude Code + `n8n-mcp` workflow to pull execution logs, diagnose schema drift, and apply a validated patch.
