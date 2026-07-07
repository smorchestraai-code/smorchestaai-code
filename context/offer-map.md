# Offer-first segmentation — the lean first layer

Before any paid enrichment, the OS maps each record to the `SMOrchestra` offer it fits,
from static data already present (title, company, industry, seniority, locale, company size). A cheap classifier,
not an enrichment step. Enrichment budget then flows only to mapped records, cheapest layer first.

## The offers and their ICPs (from `profile.icp_and_thesis.segmentation_targets`)
| # | Offer | Link | Buyer persona (ICP) | Fit signal |
|---|---|---|---|---|
| 1 | GTM Cohort (12-week) | https://smorchestra.ai/layers/gtm/cohort | Founder/CEO/CRO/VP Growth, growth-stage B2B, MENA | Title=Founder/CEO/CRO/VP Growth; has product+GTM; MENA |
| 2 | EO Founding Cohort ($497) | https://founding.entrepreneursoasis.me | Arabic-speaking aspiring/early founder, often non-technical | Individual/indie; Arabic locale; no/micro company |
| 3 | CX Executive Community + CX OS | INPUT-GAP: public URL pending | Senior CX exec (Head/VP/Director CX, Contact Center), GCC enterprise | Title contains CX/Customer Experience/Contact Center; enterprise; GCC |
| 4 | Sales Transformation (BE-BOLD) | INPUT-GAP: public URL pending | CRO/VP Sales/Head of Sales, B2B scale-up/enterprise, MENA | Title=CRO/VP Sales/Head of Sales; has a sales team; MENA |

## The offer-map decision table (BRD S5.2)
| Static profile pattern | Primary offer | Secondary | Notes |
|---|---|---|---|
| Founder/CEO/CRO at B2B co, MENA, has product + GTM | GTM Cohort | Sales Transformation | flagship route |
| CX / Contact Center / Service exec, GCC enterprise | CX OS | Sales Transformation | enterprise CX buyer |
| CRO / VP Sales / Head of Sales, B2B enterprise/scale-up, MENA | Sales Transformation | GTM Cohort | sales-leader route |
| Individual / aspiring founder / indie, Arabic, no or micro company | EO Founding | — | low-ticket, high-volume |
| SME owner (real estate, clinic, service business) | Park -> SalesMfast SME (`OFR-SalesMfast-SME`) | — | not one of the 4 offers |
| Missing only a person-level field (title/company) | route to 06 person-enrich | — | cheap credit to resolve, then re-map |
| Insufficient data even after person-enrich | Park -> cheap re-pass | — | do NOT deep-enrich on spec |
| Clear non-fit (student, competitor, vendor, junk title) | Suppress | — | never enrich |

The park lane and the suppress lane are the budget guards. A record gets company-level enrichment only after
a successful offer-map AND a fit-gate pass. `mapped_offer` and a `basis` string (which static fields drove the map)
plus a confidence are written to the ledger and mirrored as an `OFR-` tag.
