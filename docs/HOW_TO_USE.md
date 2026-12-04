# How to Use RM Automation Studio (UI-First Operating Guide)

This workspace is your **self-paced, problem-driven automation studio** for mastering **n8n**, **Make.com**, **GoHighLevel (GHL)**, and **AI hybrid workflows** — and turning every solved problem into a clean, portable **portfolio & client handover package**.

---

## 1. Core Philosophy: UI-First, Zero Client Over-Engineering

1. **You build in the UI; Antigravity / Claude acts as your Senior Architect.**
   - Don't auto-generate everything blindly via MCP while learning — clicking and wiring nodes/modules in the UI yourself is what builds genuine fluency across n8n, Make, and GHL so you can troubleshoot live on client calls.
   - **MCP (`n8n-mcp`, GHL MCP) is 100% optional.** Save it for later on your own Unraid lab (e.g., validating huge 25+ node JSONs), **never** set up `.env` or MCP per client account.
2. **Clean, Zero-Vulnerability Client Handover:**
   - **n8n client:** Import a credential-free `.json` workflow into *their* n8n → they bind their own credentials in the UI → hand over 1-page doc.
   - **Make client:** Import a Blueprint `.json` into *their* Make account → bind OAuth in the UI → hand over doc.
   - **GHL client:** Build in *their* sub-account (or load a Snapshot using Custom Values) → hand over doc.
   - Your Unraid lab (`10.0.100.5`) is strictly for **your own learning, prototyping, and live portfolio demos**.
3. **Self-Paced, Problem-Driven:**
   - Work through [PROBLEM_BANK.md](PROBLEM_BANK.md) one real-world case at a time. No artificial deadlines.

---

## 2. The 2-Stage Learning Loop (Worked Examples → Mock Client Challenges)

### Stage 1 — Familiarization (Worked Solutions + UI Replication)
For your first few cases on each app (n8n, Make, GHL):
1. Open the case's `WORKED_SOLUTION.md` (or ask AI to generate one for the next case in [PROBLEM_BANK.md](PROBLEM_BANK.md)).
2. Read **why** each tool/node was chosen, **what it does simply**, and **other client use cases** where that exact Lego brick gets reused.
3. Replicate it step-by-step in the UI (`http://10.0.100.5:15678`, Make, or GHL), pasting any error/screenshot back to debug together.
4. Export the clean, credential-free JSON / Blueprint into `workflows/<nn-slug>/` as a portfolio asset.

### Stage 2 — Confidence Testing (Mock Client Mode)
Once you recognize the building blocks across n8n, Make, and GHL:
1. Ask AI for an **unseen real-world client brief** (or bring a real Upwork job post).
2. **You** propose the toolset and node puzzle from scratch first.
3. AI critiques your design (catching edge cases, cost traps, loop bugs, and handover pitfalls), then you build & package it into a client-ready portfolio piece.

---

## 3. Where to Practice (Zero Extra NAS Containers Needed!)

- **n8n:** Use your **existing `n8n` container** on Unraid (`http://10.0.100.5:5678` or your existing `rmdonesa.com` tunnel) with a clean `Portfolio / Lab` tag or folder!
- **Databases / Trackers:** Use **Google Sheets** or **Airtable (free tier)** — that's what 90% of real freelance clients use anyway.
- **RAG Vector Store (Case 03):** Use n8n's built-in **Simple / In-Memory Vector Store** or **Supabase free tier (`pgvector`)**.
- **Other Platforms:** Open free sandboxes only when you reach those cases (**Make Free**, **GHL Dev Sandbox**, **Zapier Free**, **ManyChat Free**).
- *(Optional later: `infra/deploy-unraid.sh` and `infra/docker-compose.yml` stay in the repo as a ready-to-spin-up blueprint if you ever want a dedicated self-hosted client demo stack.)*

---

## 4. Copy-Paste Starter Prompts (Claude Code or Antigravity)

### Starting a Workshop Case (UI-First Mode)
> `Let's do Case 01 from docs/PROBLEM_BANK.md in n8n (UI-first mode, no MCP). Here is how I think I'd solve it: [your 2-3 line guess]. Critique my approach, recommend improvements, and walk me through the exact node-by-node setup in the n8n UI with why each node is needed.`

### Debugging While Building in the UI
> `I'm stuck on node [Node Name] in Case 01. Here is the input JSON and the error I'm getting: [paste error/JSON]. Explain why it happened and the exact setting/expression to fix it in the UI.`

### Scoping a Real Client Job (Upwork / Direct Client)
> `Read .agents/skills/client-discovery/SKILL.md. A client sent me this brief: [paste brief]. Recommend the best toolset (n8n vs Make vs GHL vs Hybrid), list what credentials/access I need from them, give me a clean UI build plan that is easy to hand over, and flag any edge cases or security risks.`

### Packaging a Finished Build for Clients & Portfolio
> `Read .agents/skills/portfolio-packager/SKILL.md. Here is my tested workflow JSON + test results for Case 01. Write a clean 1-page CASE_STUDY.md and a Client Handover Guide (setup steps, credential checklist, failure recovery) with zero secrets.`

---

## 5. When to Use Claude Code vs Antigravity
- **Antigravity (Gemini):** Great for interactive UI-guided walkthroughs, architecture trade-offs, pasting UI screenshots to debug, researching unfamiliar SaaS APIs, and updating your `rmdonesa.com` portfolio page.
- **Claude Code:** Great for writing complex n8n JavaScript Code nodes, regex/data transformations, curl test scripts, and (optionally later) bulk JSON generation/validation via `n8n-mcp` on your lab.
- **Switching tools:** Type `/handoff` so `HANDOFF.md` keeps both in sync.
