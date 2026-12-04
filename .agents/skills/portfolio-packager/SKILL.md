---
name: portfolio-packager
description: Convert a completed, tested workflow directory (exported JSON, test logs, SPEC.md) into a client-ready ROI case study, Mermaid architecture diagram, sanitized screenshots checklist, and interactive demo blueprint matching rmdonesa.com/automation quality.
---

# Portfolio Packager

Turn any working build in `workflows/<nn-slug>/` into a high-converting asset for `rmdonesa.com` and Upwork proposals.

## Non-Negotiable Quality Bar
Clients do not buy "I connected 12 nodes." They buy **verified systems engineering** (just like `rmdonesa.com/automation/`): measurable latency/savings, clean failover/guardrails, and a live or interactive proof.

## Output Checklist (Update `CASE_STUDY.md`)
1. **Headline & 3 Proof Metrics:** e.g., `< 15s` Lead Response | `0` Duplicate CRM Entries | `85%` Manual Entry Eliminated.
2. **The Expensive Problem (2–3 sentences):** Plain business English — hours wasted, lost leads, or bloated SaaS spend.
3. **Architecture Diagram (Mermaid `flowchart LR`):** Trigger -> Validation/Dedupe -> AI Decision/RAG -> Downstream CRM/DB -> HITL/Error Fallback. Quote any labels with parentheses.
4. **Engineering Guardrails (Your Differentiator):** Highlight 3–4 production details beginners skip (idempotency hash, strict JSON schema, HITL confidence gate, loop prevention, dead-letter alert).
5. **ROI / Cost Comparison Table:** Manual hours or Zapier cost vs your automated pipeline cost.
6. **Live / Interactive Demo Spec:** How a prospect can test it safely in 30 seconds (e.g., sandbox form -> live read-only NocoDB view, or Chatwoot widget, or 90-second screen recording).

## Sanitization Audit (Before Publishing Anywhere)
- [ ] Zero real API keys, PITs, webhook secrets, email addresses, phone numbers, or client names in exported JSONs or screenshots.
- [ ] Credentials stripped from n8n/Make JSON exports (`credentials` blocks scrubbed).
- [ ] All demo endpoints rate-limited and pointed strictly at sandbox data.
