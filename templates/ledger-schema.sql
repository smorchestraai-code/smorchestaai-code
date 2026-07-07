-- The ledger is authoritative; the CRM is the operational mirror. Adapt types to the chosen store.
CREATE TABLE record (
  record_id            TEXT PRIMARY KEY,
  external_id          TEXT,
  email_primary        TEXT,
  email_legacy         TEXT,              -- preserved on merge (never overwritten)
  phone_e164           TEXT,
  linkedin_profile_url TEXT,
  person_name          TEXT,
  title                TEXT,
  company_domain       TEXT,
  source_history       JSONB,             -- immutable provenance, append-only
  trust_lane           TEXT,              -- Trusted | Probation | Quarantine
  mapped_offer         TEXT,
  offer_map_basis      TEXT,
  email_status         TEXT,
  fit_score            NUMERIC,
  intent_trigger       NUMERIC,
  intent_engagement    NUMERIC,
  intent_score         NUMERIC,
  routing_score        NUMERIC,
  route_state          TEXT,              -- state machine (data-model.md S8.3)
  channel_lock         BOOLEAN DEFAULT FALSE,
  engaged_channel      TEXT,
  field_provenance     JSONB,             -- Evidence Packet per field
  next_reenrich_at     TIMESTAMPTZ,
  updated_at           TIMESTAMPTZ
);
CREATE TABLE signal_event (               -- append-only, never overwrite
  id           BIGSERIAL PRIMARY KEY,
  record_id    TEXT REFERENCES record(record_id),
  event_type   TEXT,
  tier         INT,
  base_weight  NUMERIC,
  source       TEXT,
  confidence   TEXT,                       -- 1st-party | verified-3rd-party | inferred | noisy
  observed_at  TIMESTAMPTZ
);
CREATE TABLE state_lock (                  -- global lock, prevents channel collision (data-model.md S8.4)
  record_id  TEXT PRIMARY KEY REFERENCES record(record_id),
  locked_by  TEXT,
  locked_at  TIMESTAMPTZ
);
