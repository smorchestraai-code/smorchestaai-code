# Sensing plan — what the OS observes, per step, and the motor category
| Step | Observation | Sensing motor |
|---|---|---|
| 02 ingest-lane | the source chunk / candidate-batch | CRM read (GHL), File |
| 03 validate | email deliverability, MX, phone shape, suppression history | Search/Act (SendGrid, libphonenumber) |
| 05 offer-map | static fields (title, company, industry, seniority, locale, size) | CRM/Data read |
| 06 person-enrich | off-page person record (email/phone/title/company size) | Scrape-person (LinkedHelper), sensing, credit-gated |
| 07 company-enrich | firmographics, news, hiring, funding | Search (Exa) -> Scrape-company (Firecrawl) -> Browse (Playwright) |
| 09 trigger-engage | external trigger signals + channel-engagement events | Search/Scrape + CRM read (GHL/Instantly/HeyReach webhooks) |
Every sensing step fills an Evidence Packet (context/evidence-packet.md). Sensing carries no audience gate (K10).
