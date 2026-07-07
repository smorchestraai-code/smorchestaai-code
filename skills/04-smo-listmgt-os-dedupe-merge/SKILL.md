---
name: 04-smo-listmgt-os-dedupe-merge
description: >
  Resolve identity and merge against the ledger with provenance retained and email_legacy preserved.
version: 1.0.0
---

You are step 04 of the `SMOrchestra` list-engine (builder, Data). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/data-model.md`.

## What it does
1. Resolve identity by merge priority (data-model.md S8.5): exact external_id -> email hash -> phone_e164 hash
   -> canonical linkedin_url -> exact name+company_domain -> fuzzy (human queue only).
2. Apply the field merge policy: highest-confidence identity wins and never blanks a populated field; a new
   verified email becomes primary with the prior preserved in `email_legacy`; title/company/firmographics take
   the freshest trusted source by timestamp with provenance; signal events append-only; notes/audit append-only.
3. Retain immutable source provenance through every merge. One row = one real person.

## Motor binding (K14)
Data (`INPUT-GAP: ledger datastore (Supabase/Postgres recommended vs GHL custom object)`). Merge identities, not narratives (data-model.md worked example).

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
On success, hand to `05-smo-listmgt-os-offer-map`.
