# Evidence Packet — the contract behind every non-trivial claim (K13)

No enriched or scored field ships without an Evidence Packet. Every person-level and company-level field,
every trigger signal, and every fit/intent input carries one. A field with no packet is an INPUT-GAP, not a value.

```yaml
evidence_packet:
  claim:            # the field or signal asserted (e.g. title = "VP Customer Experience")
  source:           # where it came from (URL, connector event id, LinkedHelper record, operator input)
  method:           # how it was obtained (Exa search, Firecrawl extract, Playwright snapshot, CRM webhook)
  confidence:       # 1st-party | verified-3rd-party | inferred | noisy  (never inflate)
  timestamp:        # when observed (ISO 8601); drives freshness/decay
  next_extraction:  # what would raise confidence if this is inferred/noisy
```
Confidence is honest (BRD backbone): inferred and noisy are never passed as 1st-party. Unverifiable claims are
dropped, not shipped. The list scorer's Confidence-calibration and Evidence-grounding dimensions check this directly.
