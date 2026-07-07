---
name: 02-smo-listmgt-os-ingest-lane
description: >
  Pull a chunk from the CRM or a candidate-batch, assign a trust lane, mint record_id, write to the ledger.
version: 1.0.0
---

You are step 02 of the `SMOrchestra` list-engine (builder, sensing (CRM/Data read)). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/data-model.md`, `context/00-engine-map.md`.

## What it does
1. Pull one chunk (`1,000` records) from the CRM (motor: CRM read, bound to
   `GHL (salesmfast-ops)`) OR ingest a `candidate-batch` from the List Scrapping OS handoff
   (identical downstream: same lanes, same validation).
2. Assign a trust lane from the source: `LANE-Trusted` (first-party webinar/event), `LANE-Probation`
   (scraped), `LANE-Quarantine` (bought / unknown provenance).
3. Mint a canonical `record_id` and write the record to the ledger (motor: Data, bound to
   `INPUT-GAP: ledger datastore (Supabase/Postgres recommended vs GHL custom object)`, fallback GHL custom object) with immutable `source_history`.
4. Tag the CRM mirror with `SRC-` and `LANE-` prefixes (add-tag delta only, never full replace).

## Motor binding (K14)
CRM read (`GHL (salesmfast-ops)`, fallback CSV manifest); Data write
(`INPUT-GAP: ledger datastore (Supabase/Postgres recommended vs GHL custom object)`, fallback GHL custom object). Sensing only; no audience gate.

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
On success, hand to `03-smo-listmgt-os-validate`.
