# 05-smo-metaos-osforge-generate reads this on emit to number the emitted skills in sequence (K16).

# Flow: list-engine client OS

> This file defines the run order of the generated client OS. The generator assigns the two-digit
> numbers on emit per this file. The numbered output is a kernel invariant (K16): every step triggers
> the next, so an operator runs one command and the OS walks a chunk to a scored, released 10/10 list.
>
> Order rule (BRD S6): orchestrator first, then builders in the lean sequence
> (validate cheaply -> offer-map from static data -> cheap person-enrich -> gated company-enrich ->
> score -> route), then the list scorer, then the list validator, then learn. K1 role order holds.

## The run order (one chunk = one run)

| Order | Step (`NN-smo-listmgt-os-[verb]`) | What it does |
|-------|------|------|
| 01 | `orchestrate` | front controller: detect run state, set scope (chunk, lanes, budget cap), route step to step, never write a deliverable |
| 02 | `ingest-lane` | pull a chunk from the CRM or a candidate-batch, assign trust lane, mint record_id, write to the ledger |
| 03 | `validate` | email verdict, phone to E.164, syntax + MX, historical suppression; quarantined + invalid = HOLD |
| 04 | `dedupe-merge` | identity resolution + merge policy against the ledger; email_legacy preserved; signal events append-only |
| 05 | `offer-map` | the lean first layer: map each record to a best-fit offer or park from static data; no paid enrichment (Human Gate A) |
| 06 | `person-enrich` | off-page person recovery only where a field is needed to map or send; re-validate; re-map; credit-capped |
| 07 | `company-enrich` | gated company-level enrichment for mapped records above the fit gate; Evidence Packet per claim (Human Gate B) |
| 08 | `fit-score` | compute fit_score against the mapped offer's ICP rubric; the fit gate decides who advances |
| 09 | `trigger-engage` | mine external trigger signals + sync channel-engagement events for records above the fit gate; Evidence Packet per signal |
| 10 | `intent-decay` | compute intent_score (trigger + engagement) with per-signal exponential decay; canonical ledger + GHL mirror |
| 11 | `route-tag` | routing_score, route_state, channel eligibility, tag taxonomy, segment, state-lock; emit add/remove tag deltas only |
| 12 | `score-list` | score the OUTPUT list against the 10/10 rubric; per-record + composite + budget gate; print path-to-10 |
| 13 | `validate-list` | coherence + readiness + no-bleed + spend-cap; lock the list or loop to 07/09/11 (Human Gate C: release) |
| 14 | `learn` | Living Lessons loop: capture dissatisfaction, score I/R/C, apply or queue per the autonomy policy |

## The numbering rule
- Format: `NN-[prefix]-[verb]`, two-digit, zero-padded. `[prefix]` resolves to `smo-listmgt-os` at generate time (K19).
- Each step triggers the next on success: step NN ends by handing to NN+1. Step 01 is entry; step 14 is terminal.
- Loops are allowed and never break numbering: a below-gate list at 12 returns to 07 (coverage), 09 (precision), or 11 (routing).
- The three human gates (A at 05, B at 07, C at 13) are the K10 approval points; sensing steps carry no gate.

## Where the generator applies this
`05-smo-metaos-osforge-generate` reads this `flow.md`, maps each skill to its step, assigns the two-digit
number and the plugin prefix, and wires each step's next step. A vertical with no `flow.md` fails lint (K16).
