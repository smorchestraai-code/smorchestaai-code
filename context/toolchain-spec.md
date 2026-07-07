# Toolchain spec — bound tool per step, in order, gate marked
| Step | Motor category | Bound tool | Gate (K10) |
|---|---|---|---|
| 02 ingest-lane | CRM read / Data write | GHL (salesmfast-ops) / ledger | none (sensing + own-store) |
| 03 validate | Search/Act | SendGrid bulk (INPUT-GAP account) + libphonenumber | none |
| 04 dedupe-merge | Data | ledger (INPUT-GAP datastore) | none |
| 05 offer-map | CRM/Data read | GHL / ledger | **Human Gate A (approve split before spend)** |
| 06 person-enrich | Scrape-person | LinkedHelper off-page | credit-spend cap (no audience gate) |
| 07 company-enrich | Search/Scrape/Browse | Exa -> Firecrawl -> Playwright/Claude-in-Chrome | **Human Gate B (spend at soft cap)** |
| 08 fit-score | Data | ledger | fit gate (threshold by offer tier) |
| 09 trigger-engage | Search/Scrape/CRM read | Exa/Firecrawl + GHL/Instantly/HeyReach | budget cap (sensing) |
| 10 intent-decay | Data/Automate | ledger + n8n (+ GHL Math-Op mirror) | none |
| 11 route-tag | CRM write / Data | GHL (add/remove tag deltas only) + ledger state-lock | eligibility only (send is downstream) |
| 13 validate-list | — | — | **Human Gate C (release the 10/10 list)** |
Every execution motor that could touch a real audience is fenced by a human gate; this OS sets eligibility, never sends (BRD S3.3).
