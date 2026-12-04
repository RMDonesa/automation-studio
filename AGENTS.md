# Project Rules & Stack (RM Automation Studio)

## Purpose
Hands-on AI & business workflow automation studio and client-delivery workbench for **n8n**, **GoHighLevel (GHL)**, **Make.com**, and **Zapier migrations** — backed by an isolated self-hosted lab on Unraid (`10.0.100.5`) and `rmdonesa.com`.

## Safety & Secrets Rules
- **Never read, print, or commit** `.env`, `.env.*`, `*.pem`, `*.key`, `credentials/`, or exported workflow JSONs containing real API keys, webhook secrets, or client PII.
- New secrets go in `.env` (gitignored) + a placeholder line in `.env.example`.
- **Hardware & NAS safety:** Never touch or modify `go2rtc` ports on Unraid (`10.0.100.5`). Keep all automation lab containers on the dedicated `ai-lab-net` Docker bridge and `/mnt/cache_drive/appdata/ai-lab/`.
- **Ask before SSH:** Always ask before running any command over `ssh nas` or `ssh opi`, or any command that deletes files or restarts live services.
- **MCP & instance isolation:** Connect write-capable MCP tools (`n8n-mcp`, GHL MCP) ONLY to lab/sandbox instances (`n8n-lab.rmdonesa.com`, GHL Developer Sandbox). Client production instances must be read-only unless explicitly approved per task.
- **Git discipline:** Never edit `main` directly. Work on a feature branch (e.g., `feat/workshop-01-receipt-ocr`) and commit small working checkpoints.

## Project Map
- Start every task with `docs/CODEMAP.md` (workflow index, infra, skills, test harnesses). Run `python3 scripts/codemap.py` after adding/moving files.
- `docs/SPRINT_14_DAYS.md` — Active 14-day build sprint tracker.
- `docs/UNRAID_LAB.md` — Unraid Docker Compose, Cloudflare Tunnel routes, Access policies, and MCP setup.
- `infra/` — `docker-compose.yml` for the self-hosted AI automation lab.
- `workflows/<nn-slug>/` — Each workflow ships with `SPEC.md`, exported `n8n/` & `make/` JSONs (credentials stripped), `fixtures/`, `tests/fire-webhook.sh`, and `CASE_STUDY.md`.

## Built-In Skills (Use Before Building!)
- **n8n work:** Always start with `using-n8n-mcp-skills` (routes to `n8n-workflow-patterns`, `n8n-agents`, `n8n-binary-and-data`, `n8n-error-handling`, `n8n-validation-expert`, etc.).
- **GoHighLevel work:** Read `.agents/skills/ghl-architect/SKILL.md`.
- **Make.com work:** Read `.agents/skills/make-architect/SKILL.md`.
- **Client scoping:** Read `.agents/skills/client-discovery/SKILL.md`.
- **Case studies & demos:** Read `.agents/skills/portfolio-packager/SKILL.md`.
- **Session end:** Run `/handoff` (`.agents/skills/handoff/SKILL.md`).

## Engineering Bar (No Toy Flows)
- Every workflow must have: input validation, idempotency/dedupe key, structured JSON output for LLM steps, deterministic fallback or Human-in-the-Loop (HITL) on low confidence, explicit HTTP response codes (`200`/`400`/`500`), and a wired Error Trigger.
- Never blind-send external emails/SMS during testing; use dedicated test accounts, Gmail Drafts, or Telegram HITL buttons.
- Keep replies short; show diffs, not whole files.

## Relay Protocol (Claude Code <-> Antigravity)
- **Session start:** Read `HANDOFF.md`, then `git log --oneline -n 10` and `git status -s`.
- **Session end or long context:** Run `/handoff` and start a new session.
