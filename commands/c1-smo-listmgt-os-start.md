---
name: c1-smo-listmgt-os-start
description: "Start or continue a SMOrchestra list run: ingest a chunk, run the numbered flow to a released 10/10 list."
argument-hint: "[chunk-source | chunk-id]"
---

# Start a list-engine run

Run the full numbered skill chain for one chunk. Invoke `01-smo-listmgt-os-orchestrate`, which detects run state,
sets scope (chunk `1,000`, budget cap `hard`), and
walks `02-ingest-lane -> 03-validate -> 04-dedupe-merge -> 05-offer-map` (Human Gate A) `-> 06-person-enrich ->
07-company-enrich` (Human Gate B) `-> 08-fit-score -> 09-trigger-engage -> 10-intent-decay -> 11-route-tag ->
12-score-list -> 13-validate-list` (Human Gate C: release).

The operator feeds the chunk, approves at the three gates, and releases the list. The OS does the scoring,
segmentation, merging, and routing. Below-gate lists loop automatically before reaching Gate C.

This is the only entry command. Pipeline steps run as SKILLS inside this chain (K20), never as extra commands.
