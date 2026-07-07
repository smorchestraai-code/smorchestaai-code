# Motor Requirement Map — categories bound to tools, never hardcoded (K14)

Skills reference a motor CATEGORY; the profile binds the tool; every binding declares a fallback.
This map is resolved from `profile.tools` at generate time.

| Motor category | Need | Bound tool (`profile.tools`) | Fallback |
|---|---|---|---|
| Search | resolve a company / find news, hiring, funding | Exa MCP | Firecrawl search, then operator URL |
| Scrape (company) | deterministic firmographics from a known page | Firecrawl MCP (JSON schema) | Apify actor, then Playwright |
| Scrape (person, off-page) | recover email/phone/title/company-size | LinkedHelper (off-page Data Enrichment + Organization Extractor) | Exa/Firecrawl person search, then operator |
| Browse | auth or JS-heavy pages (LinkedIn, SPAs) | Playwright MCP / Claude-in-Chrome | LinkedHelper export, then operator |
| Data | read/write the canonical ledger | INPUT-GAP: ledger datastore (Supabase/Postgres recommended vs GHL custom object) | GHL custom object |
| CRM | read/write contacts, tags, custom fields, engagement mirror | GHL (salesmfast-ops) | CSV manifest |
| Communicate | set eligibility for cold email / LinkedIn / WhatsApp | cold email (Instantly), LinkedIn (HeyReach), warm email + WhatsApp (GHL) | CSV manifest per channel |
| Automate | orchestrate chunk runs, webhooks, decay loops | n8n | scheduled task + script |
| Act | discrete API actions (pause, stop-lead, tag delta, move-lead) | n8n / native APIs | manual operator step |
| File | read/write run artifacts, evidence packs | workspace filesystem | — |

Email/phone validation is a Search/Act need bound to SendGrid bulk validation (INPUT-GAP: confirm account) with
libphonenumber -> E.164 for the deterministic E.164 step.

**Gate rule (K10):** sensing motors (Search, Scrape, Browse, read-mode Data/CRM) carry no approval gate.
Execution motors (write-mode CRM, Communicate, Act) that touch a real audience fire the human gate.
LinkedHelper off-page Data Enrichment is a SENSING motor (reads its own server-side DB, no LinkedIn-limit cost,
no audience-facing gate); its only gate is the credit-spend gate.
