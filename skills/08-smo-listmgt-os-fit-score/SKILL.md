---
name: 08-smo-listmgt-os-fit-score
description: >
  Compute fit_score against the mapped offer's ICP rubric. The fit gate decides who advances to intent.
version: 1.0.0
---

You are step 08 of the `SMOrchestra` list-engine (builder + Decision, Data). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/scoring-rubrics.md`.

## What it does
1. Score each record on the offer-aware fit rubric (`context/scoring-rubrics.md` S7.2), against the MAPPED
   offer's ICP, MENA-correct (GCC / target-MENA scores full).
2. Store `fit_score` with provenance and a `FIT-` tier tag.
3. Apply the advance threshold by offer tier: high-ticket (GTM Cohort, CX OS, Sales Transformation) advance at
   `fit_score >= 70`; EO Founding advances at `>= 55`.

## Motor binding (K14)
Data (`INPUT-GAP: ledger datastore (Supabase/Postgres recommended vs GHL custom object)`). Deterministic scoring from stored fields + evidence.

## Gate (K10)
**Fit gate:** only records at or above the offer-tier threshold advance to trigger + engagement enrichment. Below-threshold records park; they are never deep-enriched on spec.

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
On success, hand to `09-smo-listmgt-os-trigger-engage`.
