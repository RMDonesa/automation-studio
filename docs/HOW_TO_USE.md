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

## 2. How Every Workshop Session Works (Back-and-Forth Loop)

1. **Pick a Case** from [PROBLEM_BANK.md](PROBLEM_BANK.md) (start with Track A on your Unraid `ai-n8n`).
2. **Puzzle First (2 minutes):** Tell Claude or Antigravity how *you* would solve it (even roughly: *"Trigger on Gmail → send PDF to Gemini → if > \$200 ping Telegram"*).
3. **Get the Exact UI Blueprint:** AI critiques/refines your plan, explains *why* each tool/node fits, and gives you a **step-by-step UI guide** (exact node name, settings, expressions, JSON schema, and gotchas).
4. **Build & Test in the UI:** Replicate it node-by-node in n8n / Make / GHL. Test every node as you add it.
5. **Debug Back-and-Forth:** Paste any error message, weird JSON payload, or screenshot into chat → we fix it together → break-test edge cases (duplicates, missing fields, bad inputs).
6. **Save to Your Portfolio:**
   - Export the clean, credential-free workflow JSON / Make Blueprint / GHL checklist into `workflows/<nn-slug>/`.
   - Ask AI (with `.agents/skills/portfolio-packager/SKILL.md`) to generate your 1-page `CASE_STUDY.md` + **Client Handover Doc** you can forward straight to prospects.
   - Run `/handoff` before ending or switching between Claude Code and Antigravity.

---

## 3. One-Time Unraid Lab Finish (Only ~10 Minutes for Track A)

Your containers (`ai-n8n`, `ai-nocodb`, `ai-qdrant`, `ai-postgres`) are already running on `10.0.100.5`:
- **LAN access right now (works immediately, zero Cloudflare setup needed to start learning!):**
  - n8n Lab: `http://10.0.100.5:15678`
  - NocoDB: `http://10.0.100.5:18080`
  - Qdrant: `http://10.0.100.5:16333/dashboard`
- **When you need external webhooks (Telegram callbacks, GHL webhooks, live demos):** Add `n8n-lab.rmdonesa.com → http://10.0.100.5:15678` (with Cloudflare Access OTP on UI + **Bypass** on `/webhook/*`) and `db-demo.rmdonesa.com → http://10.0.100.5:18080` in your existing `Unraid-Cloudflared-Tunnel` (see [UNRAID_LAB.md](UNRAID_LAB.md)).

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
