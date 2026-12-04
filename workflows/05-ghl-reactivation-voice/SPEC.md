# Workshop 05 — GHL Database Reactivation & AI SMS/Voice Appointment Setter

- **Sprint Target:** Days 8–10
- **Skills to Read First:** `.agents/skills/ghl-architect/SKILL.md`, `using-n8n-mcp-skills`

## Scope
1. **Batch Scheduler:** Pull stale GHL contacts (`cold-90-days`) in throttled batches (respecting contact timezone quiet hours 09:00–19:00).
2. **Two-Way Conversation Loop:** Inbound reply webhook -> n8n AI agent handles objections, checks GHL Calendar, books appointment.
3. **Mandatory Compliance Guard:** Instant opt-out on `STOP` / `unsubscribe` / `wrong number` -> sets GHL DND flag & halts all sequences immediately.
4. **Voice AI Bonus:** Wire a free-credit Retell AI or Vapi test agent webhook into n8n for live calendar lookup + call summary writeback to GHL.
