# Scoring — three axes, decay, routing bands, and the 10/10 output rubric

Fit, trigger-intent, and engagement are separate and never collapsed into one opaque number (BRD S7.1).
```
fit_score         = sum(weighted static criteria)                          capped 100
intent_trigger    = sum(trigger_weight x source_confidence x freshness)    capped 100
intent_engagement = sum(engagement_weight x freshness)                     capped 100
intent_score      = min(100, intent_trigger + intent_engagement)
routing_score     = 0.60 x fit_score + 0.40 x intent_score
```
Hard gates (BRD S7.1): quarantined + email != valid -> HOLD; spam-trap/high-risk/bounce -> SUPPRESSED;
unsubscribe/opt-out -> SUPPRESSED (DNC); positive reply -> ENGAGED (lock, hand to human).

## Fit rubric (offer-aware, MENA-correct — BRD S7.2)
Fit is scored against the MAPPED offer's ICP, not a generic ICP. GCC / target-MENA alignment scores full.
| Fit dimension | Weight | Full-points rule (per mapped offer) |
|---|---:|---|
| Region alignment | 20 | GCC / target MENA; Arabic-locale bonus for EO Founding |
| Role / seniority match | 20 | Title matches the offer's buyer persona |
| Industry / operating model | 15 | B2B tech (GTM); CX/CCaaS (CX OS, Sales Transf.); any (EO Founding) |
| Company stage / size | 15 | growth-stage B2B (GTM); enterprise (CX OS, Sales Transf.); solo/micro (EO Founding) |
| Buying-signal proximity | 10 | has the GTM motion / sales team / CX function the offer serves |
| Data completeness | 10 | enough verified channels + company resolution to execute |
| Trust-lane bonus | 10 | trusted inbound > probationary > quarantined |

Advance thresholds: high-ticket (GTM Cohort, CX OS, Sales Transformation) require fit_score >= 70 to advance to
trigger-enrichment; EO Founding advances at >= 55 (low-ticket, high-volume).

## Trigger-intent library (four-tier, list-tuned — BRD S7.3)
| Trigger event | Weight | Tier | Half-life |
|---|---:|---|---:|
| Booked a meeting | 50 | 1 | none until disposition |
| Webinar attended live | 35 | 1 | 14d |
| Pricing/offer page visit | 25 | 1 | 14d |
| New leadership in target role | 40 | 2 | 30d |
| Hiring SDR/RevOps/CX/Growth | 20 | 2 | 21d |
| Funding / new location / expansion | 20 | 2 | 30d |
| Webinar registered, absent | 18 | 2 | 30d |
| Repeated offer-page views | 15 | 3 | 14d |
Weights are cold-start defaults, re-fit in place by the learning loop; a documented method, never an asserted fact.

## Engagement scoring (channel behavior, CRM-native feed — BRD S7.4)
| Engagement event | Source | Weight | Half-life |
|---|---|---:|---:|
| Positive reply (email/LinkedIn) | Instantly/HeyReach | lock -> ENGAGED | — |
| LinkedIn connection accepted | HeyReach | +20 | 21d |
| LinkedIn reply (neutral) | HeyReach | +30 | 21d |
| Inbound SMS/WhatsApp | GHL | +40 | 21d |
| Email clicked | Instantly | +10 | 10d |
| Email opened | Instantly | +3 | 5d |
| LinkedIn profile view / post engagement | HeyReach | +8 | 15d |
| Email bounce | Instantly/HeyReach | suppress | — |
| Unsubscribe / opt-out | any | suppress (DNC) | — |

## Decay (BRD S7.5) — canonical + operational mirror, ledger authoritative
```
freshness_multiplier = exp(-ln(2) x age_days / half_life_days)
decay_adjusted       = base_weight x freshness_multiplier
```
Operational mirror: a CRM Math-Operation workflow gives operators live decay in Smart Lists (trigger on
Last_Engagement_Date; wait 30d; if inactive subtract 15 from Engagement_Score; loop). CONSTRAINT: GHL Math
Operation cannot target custom-object fields, only standard numeric contact fields; if the ledger is a GHL
custom object, the engagement mirror must live on standard contact fields (a reason to prefer Postgres).
When aggregate intent falls below 20 the OS removes the hot-lead tag and the record drops out of active
Smart Lists with no human touch — the list is self-cleaning.

## Routing bands (BRD S7.6)
| Routing score | Route state | Action |
|---|---|---|
| 0-24 | ARCHIVED / SUPPRESSED | out of action views |
| 25-44 | READY_ENRICH | enrich more, no outreach |
| 45-64 | READY_COLD | cold multichannel eligible |
| 65-79 | Priority cold queue | top of the cold queue |
| 80-100 | READY_WARM | warm handoff: warm email, WhatsApp, or SDR |

## The 10/10 output-list rubric (the acceptance gate — BRD S7.7)
The list scorer (skill 12) scores the PRODUCED list, not copy. Weights from the `smo-mena` preset.
| Dimension | Weight | Scored on |
|---|---:|---|
| Precision | 2.0 | share of rows that are real, non-duplicate, correctly-laned (no false segment, no signal storm) |
| Routing-correctness | 2.0 | offer-map + fit + intent + route_state + channel eligibility cohere with the persona |
| Confidence-calibration | 1.0 | confidence tags honest; inferred/noisy not passed as 1st-party; each carries a next-extraction |
| Coverage | 1.0 | enrichment covered the fit + trigger fields the offer needs; no obvious blind spot |
| Evidence-grounding | 1.0 | every non-trivial field has an Evidence Packet with a checkable source |
| MENA-fit | 1.0 (floor 8.0) | region/locale handling correct; Arabic respected; calendar-aware timing tagged |
**Per-record gate > 9.0. Composite gate >= 9.0. MENA-fit hard floor 8.0.** Below gate loops back to
company-enrich (coverage), trigger-engage (precision), or route-tag (routing).
