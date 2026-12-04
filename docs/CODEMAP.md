# Code & Workflow Map (`automation-studio`)

Read this file first before searching the repo. After adding or moving files, run `python3 scripts/codemap.py`.

## Core Docs & Infrastructure
| Area | Path | Purpose |
| :--- | :--- | :--- |
| Rules (shared) | `AGENTS.md` (`CLAUDE.md` symlink) | Safety, secrets, MCP isolation, engineering bar, relay rules |
| Session handoff | `HANDOFF.md` | Latest Claude Code <-> Antigravity checkpoint |
| Operating guide | `docs/HOW_TO_USE.md` | UI-first 2-stage loop, starter prompts, & clean client handover SOP |
| Platform playbook | `docs/PLATFORM_PLAYBOOK.md` | 10-platform pricing mechanics, pros/cons, cost benchmark, & client decision tree |
| Problem bank | `docs/PROBLEM_BANK.md` | Master index of all 10 real-world worked solutions |
| Unraid lab guide | `docs/UNRAID_LAB.md` | Unraid deploy, Cloudflare Tunnel routes, Access OTP, optional MCP |
| Lab deploy | `infra/deploy-unraid.sh` + `infra/docker-compose.yml` | Pure `docker run` deployer for Unraid (`/mnt/cache_drive/appdata/ai-lab/`) + compose mirror |

## Custom Skills (`.agents/skills/` & `.claude/skills/`)
| Skill | Use When |
| :--- | :--- |
| `using-n8n-mcp-skills` (+ 14 `n8n-*`) | Any n8n workflow design, expressions, agents, binary, validation, error handling |
| `ghl-architect` | GoHighLevel API v2, PIT auth, webhooks, pipelines, loop prevention, snapshots |
| `make-architect` | Make.com scenarios, routers, iterators/aggregators, error directives, ops budgeting |
| `client-discovery` | Scoping a client brief into triggers, JSON schemas, decision rules, & ROI |
| `portfolio-packager` | Turning a tested workflow into a `rmdonesa.com`-grade case study + client handover |
| `handoff` | End-of-session checkpoint for Claude <-> Gemini relay |

## Workflows (`workflows/01` – `10`)
| # | Folder | Primary + Alternatives | Status |
| :--- | :--- | :--- | :--- |
| 01 | `workflows/01-receipt-ocr-approval/` | n8n + Make / Zapier / Power Automate | `WORKED_SOLUTION.md` + `SPEC.md` + fixtures + `fire-webhook.sh` |
| 02 | `workflows/02-email-triage-copilot/` | n8n + Make / Zapier / Power Automate | `WORKED_SOLUTION.md` + `SPEC.md` |
| 03 | `workflows/03-rag-support-bot/` | n8n + Qdrant / Voiceflow / GHL | `WORKED_SOLUTION.md` + `SPEC.md` |
| 04 | `workflows/04-order-sync-loops/` | Make + n8n / Zapier / Activepieces / Shopify Flow | `WORKED_SOLUTION.md` |
| 05 | `workflows/05-content-repurposing/` | Make + Gumloop / n8n / Zapier / Airtable | `WORKED_SOLUTION.md` |
| 06 | `workflows/06-ghl-speed-to-lead-snapshot/` | Pure GoHighLevel vs HubSpot+Zapier+Twilio | `WORKED_SOLUTION.md` |
| 07 | `workflows/07-lead-triage-ghl-hybrid/` | GHL + n8n / Make / HubSpot+Zapier / Activepieces | `WORKED_SOLUTION.md` + `SPEC.md` + fixtures + `fire-webhook.sh` |
| 08 | `workflows/08-ghl-reactivation-voice/` | GHL + n8n + Retell AI / Vapi / GHL Voice | `WORKED_SOLUTION.md` + `SPEC.md` |
| 09 | `workflows/09-zapier-cost-killer-monitor/` | Zapier → Make / Activepieces / n8n | `WORKED_SOLUTION.md` + `SPEC.md` |
| 10 | `workflows/10-social-dm-lead-funnel/` | ManyChat + n8n / Make / GHL Native DM | `WORKED_SOLUTION.md` |
