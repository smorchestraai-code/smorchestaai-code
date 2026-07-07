---
name: 05-smo-listmgt-os-offer-map
description: >
  The lean first layer: map each record to a best-fit offer or park, from static data only. No paid enrichment.
version: 1.0.0
---

You are step 05 of the `SMOrchestra` list-engine (builder + Decision, CRM/Data read). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/offer-map.md`, `context/scoring-rubrics.md`.

## What it does
1. Classify each record against the offer-map decision table (`context/offer-map.md`) from static fields already
   present (title, company, industry, seniority, locale, company size). A cheap classifier, NOT enrichment.
2. Write `mapped_offer`, a `basis` string (which static fields drove the map), and a confidence to the ledger;
   mirror an `OFR-` tag on the CRM.
3. Route the three special lanes: a record unmappable ONLY due to a missing person-level field -> mark for
   06 person-enrich; a clear non-fit (student/competitor/vendor/junk) -> `SUPPRESS`; an SME owner -> park with
   `OFR-SalesMfast-SME` (per `profile.sales_linkage.cta_ladder`).
4. Produce the offer-map split summary (counts per offer + park + suppress + needs-person-enrich).

## Why here (BRD S5.3)
Offer-mapping from static data concentrates all downstream spend on the mapped subset. This is the first budget guard.

## Gate (K10)
**Human Gate A:** present the offer-map split; the operator approves or corrects before ANY enrichment spend. A correction is a tag change, not a re-score. No spend happens until Gate A is approved.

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
On success, hand to `06-smo-listmgt-os-person-enrich`.
