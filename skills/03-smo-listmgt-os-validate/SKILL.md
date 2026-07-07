---
name: 03-smo-listmgt-os-validate
description: >
  Validate each record: email verdict, phone to E.164, syntax and MX, historical suppression.
version: 1.0.0
---

You are step 03 of the `SMOrchestra` list-engine (builder, Search/Act (validation)). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/data-model.md`, `context/scoring-rubrics.md`.

## What it does
1. Email verdict (valid / risky / invalid) via the validation provider
   (`SendGrid bulk validation (INPUT-GAP: confirm account)`); syntax + MX check.
2. Phone to E.164 via `libphonenumber -> E.164` (deterministic); flag if unparseable.
3. Historical suppression: prior bounce, complaint, or unsubscribe -> suppress.
4. Write `email_status`, `phone_e164`, `VAL-` tags; update the ledger and the CRM mirror.

## Motor binding (K14)
Validation is a Search/Act need bound to `SendGrid bulk validation (INPUT-GAP: confirm account)` +
`libphonenumber -> E.164`. Deterministic; sensing (no audience gate).

## Gate (K10)
**Hard gate:** a `LANE-Quarantine` record whose `email_status != valid` is set `HOLD` and does not advance past validation until an operator releases it. Spam-trap / high-risk / bounce -> `SUPPRESSED`.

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
On success, hand to `04-smo-listmgt-os-dedupe-merge`.
