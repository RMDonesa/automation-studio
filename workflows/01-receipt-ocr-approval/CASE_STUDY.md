# Case Study 01: AI Receipt & Invoice Extraction with Approval Guardrails

> Fill metrics after running the test suite and Day 11 Make.com comparison (use `.agents/skills/portfolio-packager/SKILL.md`).

- **Proof Metrics:** `TBD s` Processing Time | `0` Duplicate Entries | `TBD%` Manual Entry Eliminated

## The Problem
Back-office teams lose hours weekly opening emailed receipts, typing line items into spreadsheets, and manually chasing manager sign-off on high-ticket expenses.

## Architecture
*(Paste finalized Mermaid diagram and sanitized canvas screenshot after export.)*

## Engineering Guardrails
- SHA-256 idempotency prevents double-booked invoices on email retries.
- Deterministic math validation (`subtotal + tax == total`) catches OCR hallucinations before posting.
- Confidence + threshold gate routes exceptions to 1-click Telegram/Slack approval.

## Platform Comparison (n8n vs Make.com at 1,000 Receipts/Month)
| Metric | Self-Hosted n8n (Unraid) | Make.com |
| :--- | :--- | :--- |
| Monthly Ops / Executions | TBD | TBD |
| Estimated Platform Cost | TBD | TBD |
| Binary OCR Handling | TBD | TBD |
