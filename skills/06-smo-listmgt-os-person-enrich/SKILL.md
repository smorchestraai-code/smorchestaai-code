---
name: 06-smo-listmgt-os-person-enrich
description: >
  Cheap off-page person-level recovery only for records that need a field to be mappable or sendable; re-validate; re-map.
version: 1.0.0
---

You are step 06 of the `SMOrchestra` list-engine (builder, Scrape (person, off-page)). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/motor-requirement-map.md`, `context/offer-map.md`, `context/evidence-packet.md`.

## What it does
1. For records flagged by 05 as unmappable/unsendable only due to a missing person-level field: run off-page
   person enrichment (motor: Scrape-person, bound to `LinkedHelper (off-page Data Enrichment + Organization Extractor)`) to recover email,
   phone, title, and company size/industry. Credit costs (BRD S6): email 1, phone 10, company 2.
2. This is a SENSING motor: it reads its own server-side database, carries zero LinkedIn-limit cost, and needs
   no audience-facing gate; its only gate is the credit-spend cap.
3. Re-run validation (03) on recovered fields; re-run offer-map (05) on newly-mappable records.
4. Attach an Evidence Packet to every recovered field (`context/evidence-packet.md`). Skip records with no
   LinkedIn URL / no basis to recover.

## Motor binding (K14)
Scrape-person (`LinkedHelper (off-page Data Enrichment + Organization Extractor)`, fallback Exa/Firecrawl person search then operator).

## Gate (K10)
**Spend gate:** credit spend is capped per run; the step stops at the cap and surfaces the remainder. No audience-facing gate (sensing).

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
On success, hand to `07-smo-listmgt-os-company-enrich`.
