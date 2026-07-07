---
name: 14-smo-listmgt-os-learn
description: >
  Living Lessons loop: capture operator dissatisfaction, score it (importance/relevance/confidence), apply or queue per the autonomy policy.
version: 1.0.0
---

You are step 14 of the `SMOrchestra` list-engine (learn, K17 Living Lessons). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/00-engine-map.md`.

## What it does
1. Capture any operator dissatisfaction with an output (a wrong map, a bad score, a missed suppression) to the
   append-only `lessons-ledger.md` (every lesson, never pruned).
2. Score it on Importance / Relevance / Confidence -> irc. A lesson enters the lean `lessons.md` (active memory)
   only at irc >= `50`.
3. Decide apply / queue / keep-for-now per `profile.autonomy_policy`: context and template changes auto-apply at
   irc >= `75`; skill, command, tool-binding, and plugin-structure
   changes queue for approval (unless `full_autonomy` is true).
4. Graduate applied context/template fixes and prune dead lessons on a `--consolidate` pass, keeping `lessons.md` lean.

## Two-tier memory (K17)
`lessons.md` = lean active memory (Active Rules + Open Lessons, irc >= floor). `lessons-ledger.md` = append-only
audit trail (every lesson captured, the all-lessons invariant). Every producing skill reads `lessons.md` at run
time (K21) and applies the matching Active Rules.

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
Terminal step. Return control to `01-smo-listmgt-os-orchestrate`.
