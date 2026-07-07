# list-engine input rubric — outcome-tuned Axis B + leak stages

**The outcome this vertical must achieve:** a released **10/10 list** that concentrates enrichment spend on
records that truly fit an offer, under the hard budget cap, with evidence behind every non-trivial claim.

Keep the shared two-axis structure and the 40-40-20 weighting from `context/input-scoring.md`. Axis A
(Input Quality) is unchanged. Axis B (Strategic Fit) is tuned to the list-management outcome:

| # | Axis B dimension (list-tuned) | Weight | Lens |
|---|---|---:|---|
| 1 | Outcome attractiveness | 40% | Is the 10/10-list target concrete and economically worth it: does the lean order make the spend pay off? |
| 2 | Offer-map fit (message-market) | 20% | Do the offer-map patterns match real static-data signals the list actually carries? |
| 3 | ICP-vehicle fit | 20% | Is the hybrid-ledger-over-CRM vehicle right for this list's scale and trust mix? |
| 4 | Proof strength | 10% | Are the enrichment hit-rate and cost-model assumptions validated (or explicitly batch-1 gated)? |
| 5 | Differentiation | 10% | Does the approach beat enrich-everything / vendor-tax alternatives for this ICP? |

## Leak stages (list-engine funnel)
```
Ingest -> Validate -> Offer-map -> Enrich (gated) -> Score/Route -> Release
```
| Low Axis B dimension | Predicted leak stage | Why |
|---|---|---|
| Offer-map fit | Offer-map | Records map to the wrong offer or over-park; spend misfires |
| Proof strength / cost model | Enrich (gated) | Unvalidated hit-rate or cost blows the budget cap before release |
| Outcome attractiveness | Release | List clears technically but is not worth the spend it took |
| ICP-vehicle fit | Score/Route | Wrong datastore/mirror lets scores drift or collide |

Warn loudly when Axis A is high and Axis B is low: the OS will produce a technically-clean list that still
leaks at the named stage because the offer-map, the cost model, or the vehicle is not right.
