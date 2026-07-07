---
name: 11-smo-listmgt-os-route-tag
description: >
  Compute routing_score, set route_state, channel eligibility, taxonomy, segment, and the global state-lock. Add/remove tag deltas only.
version: 1.0.0
---

You are step 11 of the `SMOrchestra` list-engine (builder + Decision, CRM write + Data). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/scoring-rubrics.md`, `context/data-model.md`, `context/sales-linkage.md`.

## What it does
1. `routing_score = 0.60 * fit_score + 0.40 * intent_score`.
2. Set `route_state` by the routing bands (`context/scoring-rubrics.md` S7.6): ARCHIVED/SUPPRESSED, READY_ENRICH,
   READY_COLD, priority cold queue, READY_WARM.
3. Set channel eligibility and acquire the GLOBAL state-lock in the ledger (never per channel) so a record is
   never simultaneously active in two channels unless policy allows.
4. Apply the full tag taxonomy (`SYS-`, `OFR-`, `FIT-`, `SIG-`, `STATE-`, `OUT-`) and segment membership; emit
   the CRM projection as `add_tags[]` + `remove_tags[]` separate operations + a custom-field patch + the
   engagement mirror. NEVER full-replace tags. Throttle the writer (token bucket, ~150-200ms per contact write).

## Motor binding (K14)
CRM write (`GHL (salesmfast-ops)`) + Data. Eligibility only; this OS never sends (BRD S3.3).

## Gate (K10)
**Write is an execution motor** but sets eligibility, not a send. The audience-facing send is a downstream motion OS action behind its own K10 gate. The state-lock is the collision contract (data-model.md S8.4).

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
On success, hand to `12-smo-listmgt-os-score-list`.
