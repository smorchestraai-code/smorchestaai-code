# Run protocol — chunking, budget, cost model, human-in-the-loop

## Pre-run checklist (once, before the first chunk — BRD S9.1)
Create every GHL custom field and tag before any import; confirm the ledger datastore
(`INPUT-GAP: Supabase/Postgres (recommended) vs GHL custom object`); confirm the LinkedHelper account + credit budget + freshness threshold;
confirm the email-validation provider account; confirm the GHL location id + PIT read/write scope. Open items are
tracked in `profile.open_input_gaps`; each blocks the deliverable that depends on it, not the build (BRD S14).

## Chunk size and cadence (BRD S9.2)
1,000 records per run. One chunk = one run of the 01->14 flow.

## Cost model (BRD S9.3)
Per-record cost = validation + LinkedHelper credits (email 1, phone 10, company 2) + MCP calls, calibrated on
batch 1. The soft cap pauses at Gate B before company-enrich.

## Budget cap (hard — BRD S9.4)
Per-run cap is hard: hard. Total envelope 1,000
USD for the full backlog. The run stops at the cap and surfaces the remainder rather than overspending.

## Human-in-the-loop gates (K10, BRD S9.5)
- **Gate A (skill 05):** approve the offer-map split before any spend. Correction is a tag, not a re-score.
- **Gate B (skill 07):** authorize spend at the soft cap before company-enrich. Approve or cap.
- **Gate C (skill 13):** review the scoreboard + exceptions, release the 10/10 list or send it back.
Sensing steps (validate, offer-map read, person-enrich read, trigger mining) carry no audience gate.

## Run artifacts (per chunk — BRD S9.6)
Each run writes to the workspace: the offer-map split (Gate A), the spend ledger (Gate B), the scoreboard +
exceptions (Gate C), and the released list manifest. Templates live in `templates/`.
