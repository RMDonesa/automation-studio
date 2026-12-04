---
name: make-architect
description: Design, audit, and optimize Make.com (Integromat) scenarios, routers, filters, iterators/aggregators, error directives, blueprints, and operations budgeting — especially when rebuilding n8n flows for cloud-only SMB clients or migrating clients off Zapier.
---

# Make.com Architect

## Core Mental Model
- **Bundles & Operations:** Every module execution costs at least 1 operation *per bundle*. Uncontrolled loops burn client quotas fast.
- **Iterator -> Transform -> Aggregator:** Always pair an `Iterator` with an `Array Aggregator` / `Text Aggregator` before expensive downstream modules (LLM calls, Slack posts, CRM writes) so you batch instead of firing 50 separate operations.
- **Filter Early:** Put restrictive filters immediately after the trigger/webhook so junk payloads consume 0 downstream operations.

## Blueprint Standards
1. **Webhook First:** Prefer Instant Webhooks (`Custom Webhook` + `Webhook Response`) over polling schedules whenever the source app supports webhooks — lower latency and zero wasted polling ops.
2. **Explicit Error Handling:** Never leave external API/LLM modules without an error handler:
   - Transient `429`/`5xx` -> **Break** directive (automatic exponential retry queue) or **Resume** with safe fallback value.
   - Non-critical enrichment failure -> **Ignore** or **Resume** with `null` so the core lead/invoice still lands.
   - Terminal failure -> **Commit/Rollback** + alert Telegram/Slack with `{{error.message}}` and scenario execution URL.
3. **Structured AI Outputs:** Always enable JSON mode / structured response format on OpenAI/Claude/Gemini modules, followed by `JSON -> Parse JSON` with a defined Data Structure.
4. **Data Stores for Dedupe:** Use a Make Data Store (keyed by message ID / file hash / contact email) for idempotency on webhook retries.

## Platform Choice Rule (When Advising Clients)
- Recommend **Make.com** when the client refuses self-hosting, needs quick visual maintenance by non-devs, and runs `< 20,000 ops/month` with light loops.
- Recommend **n8n** when the client has heavy item loops, RAG/AI agents, binary OCR pipelines, strict data privacy, or high Zapier/Make bills (`> $100/month`).
