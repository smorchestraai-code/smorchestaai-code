# Data model — ledger, taxonomy, state machine, collision, merge

## Canonical ledger (BRD S4.2) — the brain, `INPUT-GAP: Supabase/Postgres (recommended) vs GHL custom object`
Owns: `record_id`, identity keys (email/phone_e164/linkedin_url/external_id), `source_history`,
`field_provenance`, the append-only `signal_event_log`, the global `state_lock`, and `Contact_Email_Legacy`.
On conflict the ledger wins and re-projects to the CRM. The CRM (GHL (salesmfast-ops))
holds the operational mirror only.

## GHL tag taxonomy (prefix-disciplined — BRD S8.1)
`SRC-` source · `LANE-` trust lane · `SYS-` pipeline position · `OFR-` mapped offer · `FIT-` fit tier ·
`SIG-` detected signal · `VAL-` validation result · `STATE-` lifecycle state · `OUT-` active outbound channel ·
`OWNER-` ownership. Example offers: `OFR-GTM-Cohort`, `OFR-EO-Founding`, `OFR-CX-OS`, `OFR-Sales-Transf`, `OFR-Park`.

## GHL custom fields (machine-readable, mirrored — BRD S8.2)
`sys_record_id, sys_source_tier, mapped_offer, fit_score, intent_score, engagement_score, routing_score,
route_state, channel_lock, engaged_channel, email_status, email_legacy, phone_e164, linkedin_profile_url,
company_domain, sig_last_event_at, sig_last_event_type, last_engagement_date, field_provenance_hash, next_reenrich_at`.
Custom fields are stable state; tags are queryable labels; Smart Lists are operator views, never business logic.
**Every custom field and tag MUST exist in GHL before any CSV import** (the importer cannot create schema on the fly).
**Never mutate tags via a full contact-update payload** — emit `add_tags[]` and `remove_tags[]` as separate ops only.

## Global state machine (BRD S8.3) — lock is global, in the ledger, not per channel
`QUARANTINED` (validation+enrichment only) · `READY_ENRICH` (enrichment only) · `READY_COLD` (Instantly/HeyReach) ·
`READY_WARM` (warm email/WhatsApp/SDR) · `ACTIVE_COLD` (new channel blocked) · `ACTIVE_WARM` (cold blocked) ·
`ENGAGED` (all automated follow-up paused) · `MEETING_BOOKED` (reminders only) · `SUPPRESSED` (no outreach) ·
`ARCHIVED` (out of action views). A record is never simultaneously active in two channels unless policy allows it.

## Collision prevention (BRD S8.4)
On any Instantly/HeyReach/GHL webhook: resolve the canonical person (email/phone_e164/linkedin_url/record_id),
acquire a distributed lock(record_id) in the ledger, apply the state change, release. Positive reply -> ENGAGED,
engaged_channel set, remove from outbound workflows, Instantly lead move/pause (Bearer), HeyReach
`/actions/stop-lead-in-campaign` (X-API-KEY). Vendor limits: HeyReach ~300 req/min + 5 retries/24h; Instantly
Bearer, ~100 req/s and 6000/min, warmup > 80%, ~30 emails/inbox/day ceiling; GHL 100 req/10s per resource,
200k/day, so the writer throttles a token bucket ~150-200ms between contact writes. A dead-letter queue
captures failed webhooks for replay.

## Merge and conflict resolution (BRD S8.5)
```
identity_match_priority: exact external_id -> email hash -> phone_e164 hash -> canonical linkedin_url
                         -> exact name+company_domain -> fuzzy name+company_domain (human queue only)
field_merge_policy:
  identity_fields:    highest-confidence source wins; never blank a populated field
  new_verified_email: becomes primary; prior email preserved in email_legacy
  title / company:    freshest trusted source wins by timestamp (LinkedHelper freshness governs acceptance)
  firmographics:      freshest trusted source wins with provenance
  outreach_state:     ledger only
  signal_events:      append only, never overwrite
  tags_in_ghl:        add/remove delta only, never full replace
  notes / audit:      append only
```
Merge identities, not narratives: a bought 2024 lead that registers for a webinar today becomes one record; the
registration is a new higher-trust event appended to the signal ledger; the bought-list source is retained as
provenance; the new first-party intent upgrades routing. The old inference never overwrites the new intent.
