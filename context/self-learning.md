# self-learning - the Living Lessons loop that lets the OS improve the OS

The kernel always ships a Living Lessons loop. The loop turns a problem with the OS output into a lesson, scores whether that lesson is worth changing the OS, and lets it change the OS, governed by an autonomy policy. It is what lets a client OS get sharper at its job over time without a human rebuilding it by hand.

This is a v0.7.0 upgrade of the prior capture-only loop. Two changes define it: the loop now READS as well as writes (every skill self-elevates from active lessons at run time, see `lessons-runtime.md`), and lesson memory is now TWO-TIER so the active file stays lean while the audit trail is never lost.

The loop is a kernel capability, not a vertical feature: every generated client OS ships with it, seeded and wired (see `05-smo-metaos-osforge-generate`). The kernel itself runs the same loop on its own builder workspace, so the forge gets better at forging.

## The loop in one line

Problem in, lesson logged to the ledger, scored on Importance/Relevance/Confidence, decided yes / no / keep-for-now, applied changes graduated into the OS and out of active memory. Every lesson is captured to the ledger; the score and the policy decide whether it reaches active memory and whether a change applies on its own.

## Two-tier memory (the leanness model)

Memory is split into two files so it can be both lean and permanent:

- `lessons.md` - LEAN ACTIVE MEMORY. This is what skills read every run. It holds only what is currently in force: an **Active Rules digest** (the distilled directives, one line each, scoped to the skills they bind) plus the **Open Lessons** still being decided (keep-for-now and queued-for-approval). When a lesson is applied, its fix graduates into the target file and the digest, and its verbose body leaves this file. Target size is a sharp claude.md, never a changelog.
- `lessons-ledger.md` - APPEND-ONLY AUDIT TRAIL. Every lesson ever, full schema, every status transition, never deleted, never edited in place. This is what outlives the context window.

The split resolves the only real tension: active memory stays lean (so skills read a tight, current set), and nothing is ever lost (the ledger keeps the full history).

## The all-lessons-captured invariant (restated for two tiers)

EVERY lesson is captured to `lessons-ledger.md`, no exceptions, even a one-off, even when the loop is off, even when rejected. Capture to the ledger is never skipped. What the score gates is ENTRY TO ACTIVE MEMORY, not capture: a low-value lesson lives in the ledger and never clutters `lessons.md`. "Not every problem warrants an active lesson" is enforced by the active-memory floor below, not by dropping the record.

Append-only applies to the ledger: a correction is a new ledger entry that references the old id; a status change is recorded against the entry. Active memory, by contrast, is curated: lessons graduate out, get pruned, and rules get deduped (see Graduation).

## Trigger taxonomy and ambient capture

A lesson can start from four kinds of signal, not only an explicit complaint:

- `defect` - a bug: the OS produced something broken or wrong.
- `inconsistency` - the build or a result contradicts the profile, a prior output, or itself.
- `outcome` - a reported real-world result (a campaign number, a reply rate, what landed or flopped).
- `preference` - the user disliked the output even though it was not broken.

Ambient capture: any skill that notices a `defect`, `inconsistency`, or `outcome` mid-run appends a lesson candidate to the ledger intake queue (a one-line candidate with trigger_type and a quote), without interrupting the run. The learn loop processes candidates on the next `/c3-...-learn` or consolidate pass. Capture is not gated to the moment the user types a complaint.

## The lesson schema

Every lesson carries:

- `id` - stable sequential id (for example `L-001`).
- `date` - when captured.
- `trigger_type` - one of: `defect`, `inconsistency`, `outcome`, `preference`.
- `trigger` - the signal, quoted verbatim when it is a user statement; for outcomes, the reported result stated plainly.
- `observed` - what the OS produced.
- `expected` - what was wanted instead.
- `root_cause` - the underlying reason the OS produced the wrong thing.
- `proposed_os_change` - the generic change that prevents a repeat (improve a context file or a template, never a per-client patch).
- `change_level` - one of: `context`, `template`, `skill`, `command`, `tool-binding`, `plugin-structure`.
- `applies_to` - the scope the resulting rule binds to: `all`, a skill name, an engine name, or a named area (for example `hooks`, `scoring`, `sends`). Drives the read-at-runtime contract.
- `importance` - 0 to 100: how much fixing this improves outputs or outcomes.
- `relevance` - 0 to 100: how central and recurring this is (breadth of skills touched; recurrence count).
- `confidence` - 0 to 100: how sure this is a real, repeatable OS problem versus a one-off.
- `irc` - the composite: `round(0.4*importance + 0.3*relevance + 0.3*confidence)`.
- `recurrence` - integer count of how many times this same lesson has resurfaced.
- `decision` - one of: `yes`, `no`, `keep-for-now` (the user's call, or the policy's when auto).
- `status` - one of: `captured`, `applied`, `applied-graduated`, `watching`, `queued-for-approval`, `rejected`.

## IRC scoring and the two floors

Score every lesson on the three axes, compute `irc`. Two floors govern what happens:

- **Active-memory floor: irc >= 50.** At or above, the lesson enters `lessons.md` (as an Active Rule if applied, or an Open Lesson if watching/queued). Below, it is ledger-only: logged, scored, never shown in active memory. This is the leanness gate.
- **Auto-apply floor: irc >= 75.** Only a lesson at or above this, AND at a `change_level` the policy marks `auto`, may apply on its own. An auto-level lesson below 75 does not auto-apply; it becomes keep-for-now and surfaces, because auto-applying a guess is worse than asking.

Approve-level changes never auto-apply regardless of irc; they queue.

## The 6 change levels

The level names where the change lands. Risk rises down the list.

- `context` - what the OS knows (a voice rule, ICP note, scoring weight, banned word, a fact). Lowest risk; reversible.
- `template` - the shape of an output (a post template, a brief, a rubric field). Low risk.
- `skill` - how a skill behaves (its logic or steps). Higher risk.
- `command` - a command (routing, arguments, add or remove). Higher risk.
- `tool-binding` - a motor or MCP binding (which connector a category binds to, a fallback, a send window, a scope). Higher risk: a wrong binding breaks sends; touches `motor-categories.md`, `toolchain-spec.md`, and `profile.tools`.
- `plugin-structure` - the plugin layout, skill numbering, manifest, or wiring. Highest risk.

## The default autonomy policy

| change_level     | default  | meaning |
|------------------|----------|---------|
| context          | auto     | apply automatically at irc >= 75 |
| template         | auto     | apply automatically at irc >= 75 |
| skill            | approve  | queue for the user to approve |
| command          | approve  | queue for the user to approve |
| tool-binding     | approve  | queue for the user to approve |
| plugin-structure | approve  | queue for the user to approve |

Low-risk levels (context, template) default to auto. The rest default to approval. The OS may improve what it knows and the shape of what it writes on its own; it does not rewrite its behaviour, its commands, its tool wiring, or its architecture without a human saying yes. `profile.autonomy_policy.full_autonomy: true` flips every level to auto at high irc; an explicit opt-in, never a default. `profile.self_learning: off` stops application but never stops ledger capture.

## The three-way decision (yes / no / keep-for-now)

When a lesson reaches a decision point (the user is asked, or the policy decides for an auto level at high irc):

- `yes` - apply it. For a context or template fix, write the change into the target file, refresh the Active Rules digest, set `status: applied-graduated`, and remove the verbose body from `lessons.md` (it now lives in the digest and the target file). For an approve-level change, apply on approval and record the file changed. The ledger logs the apply.
- `no` - reject it. Set `status: rejected`, remove it from active memory if present. The full record stays in the ledger; it is never re-proposed unless a new lesson references it.
- `keep-for-now` - hold it. Set `status: watching`, keep it in `lessons.md` Open Lessons with its `recurrence` counter. Skills read watching lessons as soft guidance. Each time the same problem recurs, increment `recurrence`, which raises `relevance` and therefore `irc`; once it crosses a floor it re-surfaces with a stronger case. This is how a maybe becomes a yes through evidence, not nagging.

## Graduation and leanness (how active memory self-cleans)

Graduation is the mechanism that keeps `lessons.md` lean:

1. On `yes` at context/template, the fix is promoted into the actual file the OS already reads, and one deduped line is written into the Active Rules digest tagged with `applies_to`. The lesson body is removed from active memory.
2. On `no`, the lesson is pruned from active memory.
3. On the consolidate pass (run by `/c3-...-learn --consolidate`), open lessons are re-scored with current recurrence, confirmed ones graduate, rejected and superseded ones are pruned, and duplicate digest rules are merged. The ledger records every graduation and prune.

The active file therefore trends toward a tight set of in-force rules plus a short list of live questions, exactly like a well-kept claude.md. The ledger absorbs the volume.

## The read-at-runtime contract (the claude.md effect)

The Active Rules digest at the top of `lessons.md` is loaded by every skill before it produces output, filtered to the rules whose `applies_to` matches that skill or its area, and applied as additional binding constraints. Watching lessons scoped to the skill are applied as soft guidance. The orchestrator loads the digest once at run start and broadcasts the relevant slice to each step it routes to; each producing skill also loads its own scoped slice. The full contract is in `lessons-runtime.md` and is enforced as kernel rule K21.

## The outcome bridge to analytics-learning

`outcome` lessons split by what they are about. A performance signal ("this hook type produced inbound, that one did not") routes to the generated OS's `analytics-learning` weight table, which already tunes angles by inbound outcome; the lesson records the routing and does not duplicate the weight. A structural signal ("the OS keeps shipping BOFU posts with no CTA, and they convert nothing") becomes a context or template fix here. The two systems never both own the same signal: weights for what-to-say-more-of, Living Lessons for what-the-OS-does-wrong.

## Where the loop lives at run time

In a generated client OS the loop is the `NN-[plugin]-learn` skill (modelled on `11-smo-metaos-osforge-learn`) and its `c3-[plugin]-learn` command, reading `profile.autonomy_policy`, writing `lessons.md` and `lessons-ledger.md` in the operating workspace, and read at run time by every skill via the contract. The kernel seeds both files into the workspace template so they exist from the first run.
