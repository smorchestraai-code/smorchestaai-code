# Deploy the SMOrchestra List Management OS
1. Unzip `smorchestra-list-engine-workspace.zip` to where the operator works.
2. `claude plugin install ./smorchestra-list-engine.plugin` from inside that workspace.
3. Complete the pre-run checklist in `run-workspace/START-HERE.md` (create GHL custom fields + tags BEFORE any
   import; confirm the ledger datastore, LinkedHelper credits, validation provider, GHL location id + PIT scope).
4. Run `/c1-smo-listmgt-os-start` on a 50-record fixture, then the first 1,000-record chunk (BRD S12.1 step 5).
