---
name: 07-smo-listmgt-os-company-enrich
description: >
  Gated company-level enrichment for mapped records above the fit gate only. Evidence Packet per claim.
version: 1.0.0
---

You are step 07 of the `SMOrchestra` list-engine (builder, Search + Scrape + Browse). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/motor-requirement-map.md`, `context/evidence-packet.md`, `context/scoring-rubrics.md`.

## What it does
1. For MAPPED records only (Gate A approved), and concentrating the deepest work on the high-value routes
   (GTM Cohort, CX OS, Sales Transformation): plan the enrichment, then Exa discovery (motor: Search) ->
   Firecrawl deterministic JSON extraction (motor: Scrape-company) -> Playwright / Claude-in-Chrome accessibility
   snapshot (motor: Browse) ONLY where auth/JS-heavy pages justify it.
2. Validate every field against a schema before any write. Attach an Evidence Packet per claim
   (`context/evidence-packet.md`): source, method, confidence, timestamp, next_extraction.
3. Write company-level fields + provenance to the ledger; mirror to the CRM.

## Motor binding (K14)
Search (`Exa MCP`) -> Scrape-company (`Firecrawl MCP (JSON schema)`)
-> Browse (`Playwright MCP / Claude-in-Chrome`), each with the fallback in `context/motor-requirement-map.md`.
This is the most expensive layer; it runs behind two guards (offer-map + fit gate).

## Gate (K10)
**Human Gate B (spend authorization):** when cumulative spend crosses the soft cap, pause and ask the operator to approve or cap. This is the second budget guard.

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
On success, hand to `08-smo-listmgt-os-fit-score`.
