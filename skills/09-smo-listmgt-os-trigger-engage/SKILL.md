---
name: 09-smo-listmgt-os-trigger-engage
description: >
  For records above the fit gate: mine external trigger signals and sync channel-engagement events. Evidence per signal.
version: 1.0.0
---

You are step 09 of the `SMOrchestra` list-engine (builder, Search + Scrape + CRM read). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/scoring-rubrics.md`, `context/evidence-packet.md`, `context/data-model.md`.

## What it does
1. Trigger-intent (external): mine the four-tier signal library events (`context/scoring-rubrics.md` S7.3) via
   Search (`Exa MCP`) + Scrape-company. Examples: new leadership, hiring
   SDR/RevOps/CX, funding/expansion, webinar registered/attended, offer-page views.
2. Engagement (channel behavior): sync events from the CRM native engagement score, Instantly webhooks, and
   HeyReach webhooks (opens, clicks, replies, connection-accepted, inbound). A positive reply is a hard gate ->
   `ENGAGED`, hand to human.
3. Append every signal to the ledger's append-only signal log with an Evidence Packet (confidence honest;
   inferred/noisy never passed as 1st-party). Skip records that are Tier-4-fit-only.

## Motor binding (K14)
Search + Scrape (external triggers); CRM read (`GHL (salesmfast-ops)`) for engagement.

## Gate (K10)
**Budget cap:** signal mining is capped per run; skip Tier-4-only records. Sensing (no audience gate).

## Idempotence (K8)
Re-running this step on the same chunk is safe: it reconciles against the ledger record_id and overwrites
only its own outputs, never appending duplicates. Drift (ledger vs CRM mismatch) triggers the recovery
procedure in `context/data-model.md`, ledger authoritative.

## Hard rules
- Cite every non-trivial claim to a `profile.*` field, a ledger record, or a named source; a missing input is
  an explicit `INPUT-GAP`, never invented (K6).
- Reference motor CATEGORIES, not tools; the tool binds from `profile.tools` with a declared fallback (K14).
- No em dashes. Banned words: leverage, synergy, ecosystem, holistic, digital transformation, innovative, cutting-edge, world-class, best-in-class. No filler.

## Next step
On success, hand to `10-smo-listmgt-os-intent-decay`.
