---
name: c2-smo-listmgt-os-validate
description: "Gate a produced list: run the list scorer then the list validator; report at-gate or the path-to-10."
---

# Validate + score the current list

Run `12-smo-listmgt-os-score-list` then `13-smo-listmgt-os-validate-list` on the current chunk's output. Report the
six-dimension 10/10 scoreboard (per-record > 9.0, composite >= 9.0, MENA-fit floor 8.0), the budget-adherence
check, and the exceptions list. On a below-gate result, name the responsible step to loop to (07 coverage,
09 precision, 11 routing). Does not release; release is Human Gate C inside the start chain.
