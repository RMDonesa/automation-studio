---
name: client-discovery
description: Turn a messy client automation request or Upwork job post into a concrete engineering spec: trigger, JSON data contract, AI decision rubric, platform recommendation (n8n vs GHL vs Make), edge cases, security boundaries, and ROI estimate. Use before building any client or workshop workflow.
---

# Client Discovery & Automation Scoping

Before writing a single node, produce a 1-page `SPEC.md` answering these 7 blocks:

## 1. Business Outcome & ROI Math
- **Current manual process:** Who does it, how many times/week, minutes per run, error rate?
- **Target metric:** Speed-to-lead (< 60s), hours saved/week, or monthly SaaS bill cut (e.g., Zapier -> n8n).
- **Pricing anchor:** Quantify monthly labor/revenue impact so fixed-price build + maintenance retainer makes immediate sense.

## 2. Platform Selection
- **GHL:** Client needs CRM, pipelines, SMS/email, calendars, reviews.
- **n8n:** Heavy loops, AI agents/RAG, OCR/binary files, custom APIs, data privacy, or high volume.
- **Make.com:** Cloud-only SMB, standard SaaS glue, low-to-medium volume.
- **Hybrid (GHL + n8n):** Agency/sales frontend + heavy AI/data backend.

## 3. Data Contract (Exact Inputs & Outputs)
- Trigger source & auth mechanism (Webhook header secret, OAuth2, PIT, polling interval).
- Exact JSON schema expected in, and exact JSON schema written out.
- **Idempotency key:** What prevents duplicate records if the trigger fires twice?

## 4. AI Decision Rubric (If AI Is Used)
- Which steps should be **deterministic code/rules** vs **LLM**? (Never use an LLM for math, regex, or static thresholds!)
- Exact strict JSON output schema + `confidence_score` field.
- **Guardrail / HITL threshold:** When does the workflow auto-execute vs pause for human approval vs create a draft?

## 5. Failure Modes & Edge Cases (List at Least 5)
- Empty/malformed payload, duplicate trigger, API `429`/timeout, out-of-scope AI query, prompt injection, infinite webhook loop, opt-out compliance.

## 6. Credentials & Data Isolation Checklist
- Dedicated test/staging account verified before touching production.
- Secrets stored in environment/credential vault only; zero secrets in repo or screenshots.

## 7. Acceptance Tests
- Define 3 concrete test payloads (`happy-path`, `hitl-or-branch`, `malformed-error`) and the exact expected result for each.
