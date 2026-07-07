---
name: 10-smo-listmgt-os-intent-decay
description: >
  Compute intent_score (trigger + engagement) with per-signal exponential decay; canonical ledger + CRM mirror.
version: 1.0.0
---

You are step 10 of the `SMOrchestra` list-engine (builder, Data / Automate). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/scoring-rubrics.md`, `context/data-model.md`.

## What it does
1. For each signal: `freshness_multiplier = exp(-ln(2) * age_days / half_life_days)` by the signal's own
   half-life; `decay_adjusted = base_weight * freshness_multiplier`.
2. `intent_trigger = sum(trigger_weight * source_confidence * freshness)` capped 100;
   `intent_engagement = sum(engagement_weight * freshness)` capped 100;
   `intent_score = min(100, intent_trigger + intent_engagement)`.
3. Write the canonical decayed value to the ledger (authoritative). Keep the CRM Math-Operation workflow as the
   operator-visible mirror (constraint: GHL Math Operation cannot target custom-object fields; if the ledger is a
   GHL custom object the mirror lives on standard contact fields).
4. When aggregate intent falls below 20, remove the hot-lead tag and drop the record from active Smart Lists
   (self-cleaning list).

## Motor binding (K14)
Data + Automate (`n8n`, fallback scheduled task + script) for the daily decay job.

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
On success, hand to `11-smo-listmgt-os-route-tag`.
