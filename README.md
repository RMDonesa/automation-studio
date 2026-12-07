# RM Automation Studio

AI & business workflow automation workbench for **n8n**, **GoHighLevel (GHL)**, **Make.com**, and **Zapier migrations** — engineered for both **Antigravity (Gemini)** and **Claude Code** with shared rules (`AGENTS.md` / `CLAUDE.md`), built-in skills, curl test harnesses, and a self-hosted Unraid NAS lab.

## Quick Start
1. **Start here:** Read [docs/HOW_TO_USE.md](docs/HOW_TO_USE.md) (UI-first loop & handover SOP) and [docs/PLATFORM_PLAYBOOK.md](docs/PLATFORM_PLAYBOOK.md) (10-platform pricing, pros/cons & client advisory cheat sheet).
2. Browse all 10 complete worked solutions in [docs/PROBLEM_BANK.md](docs/PROBLEM_BANK.md).
2. Copy `.env.example` to `.env` and fill in your lab keys (never commit `.env`).
3. Deploy `infra/docker-compose.yml` to Unraid (`/mnt/user/appdata/ai-lab/`) behind Cloudflare Tunnel.
4. Start building on a feature branch:
   ```bash
   git checkout -b feat/workshop-01-receipt-ocr
   ```
5. Fire the Workshop 1 test harness once your n8n webhook is live:
   ```bash
   ./workflows/01-receipt-ocr-approval/tests/fire-webhook.sh
   ```

---

Maintained by Rey Maurice Donesa: Systems, Network, IoT & Solar Automation in General Santos City (https://rmdonesa.com/).
