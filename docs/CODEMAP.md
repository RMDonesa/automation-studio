# Code & Workflow Map (`automation-studio`)

Read this file first before searching the repo. After adding or moving files, run `python3 scripts/codemap.py`.

## Core Docs & Infrastructure
| Area | Path | Purpose |
| :--- | :--- | :--- |
| Rules (shared) | `AGENTS.md` (`CLAUDE.md` symlink) | Safety, secrets, MCP isolation, engineering bar, relay rules |
| Session handoff | `HANDOFF.md` | Latest Claude Code <-> Antigravity checkpoint |
| Operating guide | `docs/HOW_TO_USE.md` | UI-first workflow, starter prompts, & clean client handover SOP |
| Problem bank | `docs/PROBLEM_BANK.md` | 9 real-world client cases across n8n, Make, GHL & Hybrid (self-paced) |
| 14-day checklist | `docs/SPRINT_14_DAYS.md` | Optional fast-track checklist reference |
| Unraid lab guide | `docs/UNRAID_LAB.md` | Docker Compose deploy, Cloudflare Tunnel, MCP wiring |
| Lab deploy | `infra/deploy-unraid.sh` + `infra/docker-compose.yml` | Pure `docker run` deployer for Unraid (`/mnt/cache_drive/appdata/ai-lab/`) + compose mirror |

## Custom Skills (`.agents/skills/` & `.claude/skills/`)
| Skill | Use When |
| :--- | :--- |
| `using-n8n-mcp-skills` (+ 14 `n8n-*`) | Any n8n workflow design, expressions, agents, binary, validation, error handling |
| `ghl-architect` | GoHighLevel API v2, PIT auth, webhooks, pipelines, loop prevention, snapshots |
| `make-architect` | Make.com scenarios, routers, iterators/aggregators, error directives, ops budgeting |
| `client-discovery` | Scoping a client brief into triggers, JSON schemas, decision rules, & ROI |
| `portfolio-packager` | Turning a tested workflow into a `rmdonesa.com`-grade case study + live demo |
| `handoff` | End-of-session checkpoint for Claude <-> Gemini relay |

## Workflows (`workflows/`)
| # | Folder | Platforms | Status | Test Harness |
| :--- | :--- | :--- | :--- | :--- |
| 01 | `workflows/01-receipt-ocr-approval/` | n8n + Make | Worked solution + fixtures ready (`WORKED_SOLUTION.md`) | `tests/fire-webhook.sh` |
| 02 | `workflows/02-lead-triage-ghl/` | n8n + GHL API v2 + NocoDB | Spec + fixtures ready | `tests/fire-webhook.sh` |
| 03 | `workflows/03-rag-support-bot/` | n8n + Qdrant + Chatwoot | Spec stub ready | TBD (Day 4) |
| 04 | `workflows/04-email-triage-copilot/` | n8n + Gmail + Telegram | Spec stub ready | TBD (Day 3) |
| 05 | `workflows/05-ghl-reactivation-voice/` | GHL + n8n + Voice AI | Spec stub ready | TBD (Days 8–10) |
| 06 | `workflows/06-zapier-migration-monitor/` | Zapier -> Make/n8n + Error Trigger | Spec stub ready | TBD (Days 11–12) |
