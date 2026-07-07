# SMOrchestra List Management OS — engine map

**OS type:** Decision + Governance (Execution cadence). It scores and routes records (Decision) and
enforces the 10/10 acceptance gate, blocking anything below it (Governance), on a chunked run rhythm (Execution).

**The one job (BRD S1):** turn a chunk of mixed-trust records into a **10/10 list** — validated, deduped,
E.164-normalized, offer-mapped, fit-and-intent scored with decay, enriched with an Evidence Packet behind
every non-trivial claim, fully tagged and segmented, provenance retained on merge, with a machine-readable
route_state and next action per record — under a hard per-run budget cap.

**The design principle (BRD S0):** the OS does the thinking; the team runs the machine and approves at gates.
The operator never scores, segments, or resolves a merge. They feed a chunk, approve a spend, review the
exceptions the OS surfaces, and release the list. If an operator is making a scoring judgment, the OS has failed.

**Architecture (BRD S4):** a hybrid canonical ledger above `GHL (salesmfast-ops)`. The ledger
owns record_id, provenance, the append-only signal log, and the global state-lock. The CRM stays the operational
mirror (tags, custom-field mirrors, native engagement score, Smart Lists). On conflict the ledger wins and re-projects.

**Backbone inherited (BRD S1):** the four-tier signal ontology, tier-based exponential decay, honest confidence
tagging, the Evidence Packet contract, per-item + composite scoring gates, and the Living Lessons loop, applied
to list management rather than reinvented.

**Lean sequencing (the spend guard, BRD S5.3):** validate cheaply -> offer-map from static data -> recover
person-level fields cheaply only where needed -> deep company-level enrichment and scoring only for records that
map and clear the fit gate. Two gates protect the budget: the offer-map gate and the fit gate.

**Boundary (BRD S3.3):** the OS sets a record's eligibility and state; it never sends. The state-lock is the
contract that keeps downstream channels from colliding.
