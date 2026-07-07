---
name: 13-smo-listmgt-os-validate-list
description: >
  Coherence + readiness + no-bleed + spend-cap. Lock and release the 10/10 list or loop back.
version: 1.0.0
---

You are step 13 of the `SMOrchestra` list-engine (validator). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/data-model.md`, `context/run-protocol.md`, `context/scoring-rubrics.md`.

## What it does
1. Confirm every released record has a lane, an offer-map, a route_state, an Evidence Packet behind every
   non-trivial field, and a machine-readable next action.
2. Confirm no cross-offer bleed (a record is not double-mapped or contradictorily tagged) and that spend <= the
   hard cap.
3. If all pass, lock the list. If any fail, return the exceptions list and loop to the responsible step
   (07 coverage, 09 precision, 11 routing).

## Exceptions list
Produce the exceptions the operator reviews at Gate C: HOLD records, human-review-queue merges, over-cap records.

## Gate (K10)
**Human Gate C (release):** present the scoreboard + exceptions; the operator releases the 10/10 list or sends it back. Release is the only path to downstream motion OSes.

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
On success, hand to `14-smo-listmgt-os-learn`.
