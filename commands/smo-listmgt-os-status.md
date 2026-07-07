---
name: smo-listmgt-os-status
description: "Show spend-to-date, credits used, records done, and the running list score for the open chunk."
---

# Run dashboard

Read `_run-state.yaml`, the spend ledger, and the last scoreboard. Print: chunk id + progress, records done /
in-flight / held, spend-to-date vs the cap (`1,000` USD envelope), LinkedHelper
credits used, the current list composite score, and the open INPUT-GAPs from `profile.open_input_gaps`.
