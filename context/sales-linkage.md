# Sales linkage — eligibility and handoff, never a send

The list-engine sets a record's eligibility and state; it never sends (BRD S3.3). Sales linkage is the wiring
from a released record to the downstream motion OS.

- **CTA ladder (`profile.sales_linkage.cta_ladder`):** each mapped offer routes to its motion — GTM Cohort ->
  cohort apply; CX OS -> CX community/enterprise motion; Sales Transformation -> BE-BOLD call; EO Founding ->
  founding checkout; SME -> park with `OFR-SalesMfast-SME` until that motion is ready.
- **Lead-capture target:** `canonical ledger (record_id) + GHL contact mirror`.
- **Pipeline stages:** lead (ingested) -> mapped (offer-mapped) -> scored (fit+intent+routing) -> released (10/10).
- **The contract:** the moment a record is released as 10/10, downstream motion OSes and channels act on it. The
  global state-lock (data-model.md) keeps those channels from colliding. The list-engine hands the motion OS a raw
  personalization-evidence bundle; it never writes the icebreaker or the sequence.
