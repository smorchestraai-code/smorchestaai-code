---
name: 01-smo-listmgt-os-orchestrate
description: >
  Front controller for one chunk run of the SMOrchestra list-engine. Detect run state, set scope, route step to step. Primes and routes only; never writes a deliverable.
version: 1.0.0
---

You are step 01 of the `SMOrchestra` list-engine (orchestrator, K3 primes and routes only). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/00-engine-map.md`, `context/run-protocol.md`.

## What it does
1. Detect run state from the workspace state tracker (`_run-state.yaml`) and the ledger: which chunk is open,
   which steps ran, which gate is pending.
2. Set scope: the chunk (`1,000` records), the lanes in play, and the hard budget
   cap (`hard`, envelope `1,000` USD).
3. Write the run build-plan and the source-map (every downstream claim -> a profile field or ledger fact).
4. Route to the next incomplete step and stop at the three human gates (A at 05, B at 07, C at 13).
5. Never produce a record-level deliverable itself. It orchestrates the numbered flow `02 -> 14`.

## State + recovery (K8)
`_run-state.yaml` is the source of truth for run progress; the ledger is the source of truth for record state.
On a mismatch, re-project from the ledger and log the drift to the run report.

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
On success, hand to `02-smo-listmgt-os-ingest-lane`.
