# lessons-runtime - the read-at-runtime contract (lessons.md as the OS's claude.md)

This is the half of the Living Lessons loop that READS. The learn loop (`self-learning.md`) writes lessons; this file defines how every skill loads them at run time and elevates itself from them. Together they make `lessons.md` behave like a claude.md the OS wrote for itself: a standing set of directives the OS obeys on every run. Enforced as kernel rule K21.

## What gets read

`lessons.md` (the lean active file) has two readable sections:

- **Active Rules digest** - one line per in-force rule, each tagged `[applies_to: <scope>]`. These are HARD constraints: a producing skill must obey every rule whose scope matches it, on top of its own instructions and the profile.
- **Open Lessons** - keep-for-now (`watching`) and `queued-for-approval` entries. These are SOFT guidance: a producing skill should heed the watching lessons scoped to it and avoid repeating the problem, but they are not yet binding.

`lessons-ledger.md` is NOT read at run time. It is the audit archive; only the learn loop and consolidate pass read it.

## Scope matching (`applies_to`)

Each rule names the scope it binds to. A skill applies a rule when the scope is:

- `all` - every skill applies it.
- a skill name (for example `linkedin-writer`) - only that skill applies it.
- an engine name (for example the engine slug) - only skills writing for that engine apply it.
- a named area: `hooks`, `voice`, `scoring`, `sends`, `cta`, `evidence`, `creative`, `modeling` - skills that own that area apply it (the writer owns `hooks`/`voice`/`cta`, the scorer owns `scoring`, the publish/motor skills own `sends`, and so on).

When in doubt a skill applies the rule; over-applying a sharpened rule is safe, ignoring one is not.

## The contract, step by step

1. **Orchestrator loads once, broadcasts.** At run start the orchestrator reads `lessons.md`, and for each step it routes to, passes the slice of Active Rules and watching lessons whose scope matches that step. This means the active rules travel with the run even if a downstream skill forgets to read.
2. **Every producing skill loads its own slice.** Before generating output, each skill that writes a deliverable (writer, scorer, creative, publish, idea, analytics, orchestrator) reads `lessons.md`, filters Active Rules and watching lessons to its scope, and treats the Active Rules as binding constraints layered onto its instructions.
3. **Apply, then produce.** The skill produces output that satisfies every matched Active Rule. If a matched rule conflicts with a base instruction, the rule wins (it is the most recent evidence-backed correction); if a rule conflicts with the profile or a kernel rule, the profile and kernel win and the conflict is logged as a new lesson.
4. **Note what was applied.** A skill that materially changed its output because of a rule notes the rule id in its handoff, so the loop can see which rules are doing work (and which never bind, a prune candidate).

## The standard Load line every skill carries

Every generated skill, and every forge skill, includes this in its "Always load first" block:

> Load the operating workspace `lessons.md`. Apply every Active Rule whose `applies_to` scope matches this skill as a binding constraint; heed watching lessons in scope as soft guidance. Active Rules override base instructions on conflict; the profile and kernel rules override Active Rules.

The generator (`05-smo-metaos-osforge-generate`) injects this line into every emitted skill's load block (K21). A skill without it fails lint.

## Why this is the moat

A skill that only follows its template produces the same quality forever. A skill that reads the Active Rules digest every run inherits every correction the OS has earned: the hook rule that was too soft, the CTA that was missing, the send window that bounced. The digest is small (graduation keeps it lean), scoped (each skill reads only what binds it), and current (consolidate prunes the dead rules). That is in-context learning that outlives any single context window: the lesson was learned once, written to a file the OS reads forever, and the verbose history sits in the ledger out of the way.
