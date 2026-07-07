---
name: 12-smo-listmgt-os-score-list
description: >
  Score the OUTPUT list against the 10/10 rubric: per-record + composite + budget gate. Print score + path-to-10.
version: 1.0.0
---

You are step 12 of the `SMOrchestra` list-engine (scorer, K5). **Load first (K21):** the operating-workspace `lessons.md` and apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; `${CLAUDE_PLUGIN_ROOT}/context/00-engine-map.md`; and the context files named below. Read `profile.yaml` for every client value; hardcode nothing (K7).
Context for this step: `context/scoring-rubrics.md`, `context/run-protocol.md`.

## What it does
1. Score the produced list (not copy) on the six-dimension 10/10 rubric (`context/scoring-rubrics.md` S7.7):
   Precision (2.0), Routing-correctness (2.0), Confidence-calibration (1.0), Coverage (1.0),
   Evidence-grounding (1.0), MENA-fit (1.0, floor 8.0). Composite = weighted mean.
2. Apply the gates: per-record > 9.0, composite >= 9.0, MENA-fit hard floor 8.0, AND the run stayed within the
   budget cap (`context/run-protocol.md`).
3. Print the scoreboard and a one-line path-to-10 per under-target dimension.
4. Below gate: loop back to `07-smo-listmgt-os-company-enrich` (coverage), `09-smo-listmgt-os-trigger-engage` (precision),
   or `11-smo-listmgt-os-route-tag` (routing).

## Gate presence (K5)
This is the per-asset (per-record) + composite scorer. Every list shows its score and a path-to-10.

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
On success, hand to `13-smo-listmgt-os-validate-list`.
