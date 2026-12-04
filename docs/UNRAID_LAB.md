# Unraid NAS AI Automation Lab (`10.0.100.5`)

Isolated self-hosted sandbox & live portfolio demo stack on Unraid, exposed cleanly via Cloudflare Tunnel under `rmdonesa.com` with zero open router ports.

> **Safety reminder:** Never touch `go2rtc` ports on `10.0.100.5`. All containers below run on an isolated `ai-lab-net` bridge and custom ports (`15678`, `16333`, `18080`, `13000`) to avoid collisions with existing Unraid services.

## 1. Deploy on Unraid (`/mnt/user/appdata/ai-lab/`)
1. Create the directory on Unraid and copy `infra/docker-compose.yml` + your filled `.env`:
   ```bash
   mkdir -p /mnt/user/appdata/ai-lab
   ```
2. Ensure Postgres initializes the secondary databases (`nocodb`, `chatwoot`) on first start (or create them via `psql` once Postgres is up):
   ```bash
   docker exec -it ai-postgres psql -U "$POSTGRES_USER" -d postgres -c "CREATE DATABASE nocodb;"
   docker exec -it ai-postgres psql -U "$POSTGRES_USER" -d postgres -c "CREATE DATABASE chatwoot;"
   ```
3. Bring up the core Day 1 stack (Postgres+pgvector, Qdrant, n8n, NocoDB):
   ```bash
   cd /mnt/user/appdata/ai-lab && docker compose up -d
   ```
4. On Day 4 (Workshop 3), enable Chatwoot + Redis without touching existing containers:
   ```bash
   cd /mnt/user/appdata/ai-lab && docker compose --profile chatwoot up -d
   ```

## 2. Cloudflare Tunnel & Zero Trust Routing
Add these Public Hostnames in Cloudflare Zero Trust (`Networks -> Tunnels`):

| Public Hostname | Target Service (Unraid LAN / Docker) | Cloudflare Access Policy |
| :--- | :--- | :--- |
| `n8n-lab.rmdonesa.com` | `http://10.0.100.5:15678` | **Protect editor UI** with email OTP; add a **Bypass** policy for `/webhook/*` and `/webhook-test/*` so external webhooks (GHL, Telegram, curl) pass through! |
| `db-demo.rmdonesa.com` | `http://10.0.100.5:18080` | Protect admin UI; share read-only NocoDB views for client demos. |
| `chat-demo.rmdonesa.com` | `http://10.0.100.5:13000` | Public widget endpoint for live Workshop 3 demos (Day 4). |

*(Do NOT expose Qdrant port `16333` or Postgres `5432` publicly — keep them LAN/Docker-internal only.)*

## 3. Wiring MCP to Claude Code & Antigravity
1. In n8n (`https://n8n-lab.rmdonesa.com`), go to **Settings -> n8n API** and create an API key.
2. Add `n8n-mcp` to Claude Code (store key locally, never commit):
   ```bash
   claude mcp add n8n-mcp \
     -e MCP_MODE=stdio \
     -e N8N_API_KEY="YOUR_LAB_KEY" \
     -e N8N_BASE_URL="https://n8n-lab.rmdonesa.com" \
     -- npx -y n8n-mcp
   ```
3. For GoHighLevel (Day 5), register the GHL MCP server with your **Developer Sandbox PIT** only.
4. **Rule:** Never point write-enabled MCP configs at a client production instance.
