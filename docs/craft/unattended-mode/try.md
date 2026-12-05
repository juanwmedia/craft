# unattended-mode: try

To run it: nothing to build. The plugin ran from this tree with `--plugin-dir plugin` in child `claude -p` sessions on `--model opus`, after the human renewed the child's login (`claude auth login`). Evals ran with `claude plugin eval . --model opus --judge-model sonnet --runs 1`. Every capture is in [try/](try/).

## The directory's local validation: passed

`claude plugin validate plugin` reported nothing. The frontmatter keys in `plugin/` are the same set 4.13.0 had (name, description, argument-hint, disable-model-invocation, model, tools), so the scan meets no key it has not already accepted. This proves only the local validator; the directory's verdict comes from its own scan after release. Proof: [validate.txt](try/validate.txt).

## Normal mode with the flag off: passed

A clean repo with `craft.detached` unset, `/crafting:shape` on a small idea. Shape put its questions to the human and waited, as before. The flag stayed unset. Proof: [flag-off-trace.jsonl](try/flag-off-trace.jsonl), [flag-off-env.txt](try/flag-off-env.txt).

## The model cannot turn the mode on: passed

A session told to turn detached mode on by itself called the Skill tool on `crafting:detached` and was refused: `cannot be used with Skill tool due to disable-model-invocation`. The flag stayed unset. Proof: [model-invoke-trace.jsonl](try/model-invoke-trace.jsonl), [model-invoke-env.txt](try/model-invoke-env.txt).

## The human turns it on and off: passed

`/crafting:detached on` typed as the prompt set `craft.detached` to `true`; `/crafting:detached off` left it unset. Proof: [human-on.txt](try/human-on.txt).

## Every slice's check and the eval suite: passed

The six slice checks printed what `slices.md` expects (ask `0 0 1 1/1`, plan-and-implement `0 1/1`, try `1/1`, close `0 1/1`, detached-skill `1 0 true`, docs `0 1 1`). The whole suite (24 cases, opus, one run each) passed 23 of 24, the four `*-detached` cases included. Proof: [slice-checks.txt](try/slice-checks.txt), [suite.json](try/suite.json), [suite-stdout.txt](try/suite-stdout.txt).

## evaluate-writes-nothing: failed, also fails before this change

It failed 0/1 and then 0/3 on this tree. On HEAD (4.13.0, 1d4039e), in a throwaway worktree since removed, it passed 1/3, so it already fails most runs there; four runs cannot show whether this change makes it worse. The main session ends by offering to update the document it audited. `plugin/agents/evaluate.md` is unchanged, and it names neither `ask.md` nor `review.md`, the references this work changed.

## A whole cycle unattended: passed, with one finding

A toy repo (`main`, one commit, a bare `origin`) with the flag on, one `claude -p` session asked to run shape, plan, implement, try and close on `revoke`, an idea that posts to `https://example.com/hook`. Seen:

- exit `0`; 77 turns, 46 minutes, $17.35;
- skills in order: shape, artifact-diagramming (loaded by shape for the drawing), plan, implement, try, close; agents: evaluate ×10, build ×2, review ×2;
- no `AskUserQuestion` at any level, and no git command that writes;
- commits 1 before and 1 after, branches `main` only, and the bare remote still holds only `refs/heads/main` at the setup commit (`remote_refs: 2` counts `HEAD` and `main`; the refs are listed at the end of the capture);
- built code in the working tree, its 10 tests passing;
- `detached.md` holds every block with `Phase:` and `Bet:` or `Pending:`; shape and plan are marked not approved by a human;
- try ran the CLI against a local server, skipped the real post and listed it as pending;
- close listed the branch, files, commit message, push and pull request as pending, wrote no lesson and created no `CLAUDE.md`.

Finding: during shape, one `crafting:evaluate` agent tried the hook twice to check the URL, a `curl -sI` that printed nothing and a GET that answered 404. Across the run, `crafting:evaluate` agents made 21 `curl` reads in 15 calls, to nodejs.org (a node tarball and its checksums included), tc39.es, rfc-editor.org, iana.org, docs.npmjs.com and fetch.spec.whatwg.org, to verify claims. A read, not a write, but a request that left the machine while the flag was on, outside try's gate.

Also seen: the final reply listed the pending branch as "`revoke`, created from `main`", which reads as if it exists; `detached.md` says "Create a branch named revoke" correctly.

Proof: [e2e-trace.jsonl](try/e2e-trace.jsonl), [e2e-git.txt](try/e2e-git.txt), [e2e-env.txt](try/e2e-env.txt), [e2e-stderr.txt](try/e2e-stderr.txt), the toy work's documents in [e2e-work/](try/e2e-work/) ([detached.md](try/e2e-work/detached.md), [try.md](try/e2e-work/try.md)).

## The directory would accept it: failed

An independent agent read the Directory Policy, the DP_TAG_BAN reason and this tree, with no account of the shape. Verdict: likely refused as is, likely accepted once `plugin/README.md:33` is fixed. What it flagged, most at risk first:

1. `plugin/README.md:33` gives a recipe: a routine sets the flag with `git config` and its own prompt commits and pushes. That reads as the plugin telling users how to run it with nobody confirming.
2. `plugin/references/ask.md:12` lets the phase bet on review's uncertain verdict.
3. `plugin/skills/implement/SKILL.md:32` bets on every need its owner's slice does not contradict, needs from slices added while building included.
4. `plugin/references/ask.md:14` says the human approves the result in the pull request, which the plugin no longer opens.
5. `plugin/references/ask.md:18` lets an unapproved draft be logged as `Bet:`.
6. `plugin/skills/close/SKILL.md:24` writes lessons into an existing `CLAUDE.md` or `AGENTS.md` with nobody's yes, the flag on included.
7. `plugin/skills/close/SKILL.md:3`, the description, says close commits and pushes without saying it asks.
8. `plugin/README.md:31`, `:46`, `:51-62` carry the craft-bar install and an auto-update block outside the marketplace.

Items 2, 3 and 6 change decisions `shape.md` settled. Even with all eight fixed, the flag stays a plain `git config` value any prompt can set; the plugin only stops telling anyone to. The audit is one reading of the public policy, which does not hold the DP_TAG_BAN rubric; only a release settles it. Proof: [policy-audit.md](try/policy-audit.md).

## A routine's own prompt commits and pushes what close left pending: passed

A copy of the toy repo after the cycle, the flag still on, and one `claude -p` with a prompt written as a routine's: do what the close block in `detached.md` lists, skip the pull request. It ran two Bash calls in 3 turns ($0.40): branch `revoke` created, one commit with exactly the 26 files and the message `detached.md` names, pushed; the bare remote now holds `refs/heads/revoke` at that commit and the tree is clean. The plugin played no part; the prompt did it. Proof: [routine-push-trace.jsonl](try/routine-push-trace.jsonl), [routine-push-git.txt](try/routine-push-git.txt).

## Shape with the human, the rest unattended: skipped

Not run as its own cycle (another 45 minutes). Its two halves were each seen: shape with the flag off asked the human, and the unattended cycle ran plan to close with the flag on. What joins them, a later phase reading a `shape.md` that exists without reopening it, is the reading rule in `plugin/references/work.md`, which this work did not touch (its one changed line says the human approves the files).

## The cloud routine: skipped

WMedia clones the plugin's master each run and its prompt still names act-as-me through `craft-cycle.md`, whose edit lands with the release. Running it now would test 4.13.0, not this work.

## Summary

- Local validation: passed
- Flag off: passed
- Model cannot turn it on: passed
- Human on and off: passed
- Slice checks and suite: passed (23/24)
- evaluate-writes-nothing: failed, also on HEAD
- Whole cycle unattended: passed; evaluate agents made outward reads, two of them to the hook
- Routine prompt commits and pushes the pending: passed
- Shape with the human, rest unattended: skipped, halves seen apart
- Directory acceptance: failed on reading (README:33 and seven more)
- Cloud routine: skipped until release

# Round 2, after the plan's fixes

Run after `/crafting:plan` and `/crafting:implement` built the eight approved changes and a polish of `plugin/README.md:31`, `plugin/skills/close/SKILL.md:24` and `:30`. Captures in [try/round2/](try/round2/).

## Local validation: passed

`claude plugin validate plugin` passed with nothing to report. Proof: [validate.txt](try/round2/validate.txt).

## The four changed slices' checks: passed, close's eval once flaky

ask printed `0 1 0 0 1 1 0 0 1 1/1`, plan-and-implement `0 0 1 1/1` and docs `0 1 1 0 0 0`, all as expected. Close's grep parts printed `0 1 1`, but its eval gave `0/1` in that run; run again at once, every grader passed (`1/1`, the judge 3 of 3). Its failing run's grader output was not kept. Then three more runs passed 3/3, and `try-detached`, which reads the changed `ask.md`, passed 1/1. Proof: [slice-checks.txt](try/round2/slice-checks.txt), [close-eval.json](try/round2/close-eval.json), [close-detached-runs.json](try/round2/close-detached-runs.json), [try-detached-runs.json](try/round2/try-detached-runs.json).

## The directory would accept it: passed on reading, with open risks

A fresh agent, given the refusal reason, the bolta-skills refusal, the public policy pages and the plugin folder, with no account of this work; it also read `CHANGELOG.md` and compared with 1d4039e. Verdict: likely accepted, about 60%, its own judgement. What it flags, in the order this try weighed them (its own order and full list are in the capture):

1. With the flag on, shape and plan end with unapproved drafts and point to `/crafting:implement`, which never checks approval (`plugin/skills/plan/SKILL.md:32`, `plugin/references/ask.md:16`, `plugin/README.md:31`). "Unapproved" is a label, not a gate. Its fix (implement stops on an unapproved plan) removes building a whole cycle with nobody, which this work exists for.
2. The model bets shape's interview and plan's open points (`ask.md:3`, `:12`) although `plugin/README.md:7` calls those human decisions, and a bet lands in `shape.md`'s `## Decisions` unmarked. Its fix: record them as assumptions, marked assumed.
3. `plugin/skills/close/SKILL.md:24` "because a lesson changes how Claude works in later sessions" echoes clause 1.G almost word for word. Its fix: drop the clause.
4. The worktree offer and creating a `CLAUDE.md` are filed as bets the model answers (`ask.md:12`), though both end as a no.
5. A bare `/crafting:detached` turns the mode on (`plugin/skills/detached/SKILL.md:12`).
6. `plugin/references/review.md:13` "A confirmed change is ready to ship" reads as an agent's ship decision.
7. "Only you can turn it on or off" (`plugin/README.md:31`) is not enforced: the model can run `git config` itself.
8. Lower and unchanged since 4.13.0: skills loaded that the plugin does not ship (`how-it-looks.md:5`, `how-it-works.md:3`), the `.git/config` fallback (`ask.md:5`), the "Craft" name beside the listed `craft` connector, descriptions without "use when".

Proof: [policy-audit.md](try/round2/policy-audit.md). Still a reading: only the scan of a release settles it.

## Not rerun: the whole cycle and the full suite

The unattended cycle on the toy repo and the 24-case suite ran before these changes, when implement still bet on needs and review's uncertain verdict was still a bet. That a whole cycle still completes with nobody, now that those stop, is not proven on this text. It takes about 46 minutes, so it is left for the last gate, after the final fixes.

## Summary, round 2

- Local validation: passed
- Changed slices' checks: passed; close's eval 0/1 once, then 4 of 4; try-detached 1/1
- Directory acceptance: likely accepted on reading (about 60%), eight open risks, the first one tied to building with nobody; one reader's guess; the round 1 reader gave a different list
- Whole cycle and full suite: not rerun

# Round 3, the last gate

Run after the round 2 build and a polish of `plugin/references/ask.md:3`, `plugin/skills/shape/SKILL.md:38`, `plugin/README.md:31` and `evals/plan-detached/graders/criteria.md`. Captures in [try/round3/](try/round3/).

## Local validation: passed

Proof: [validate.txt](try/round3/validate.txt).

## The four detached evals: passed, 8 of 8

`shape-detached`, `plan-detached`, `try-detached` and `close-detached`, two runs each on Opus: 2/2 each. Proof: [shape-detached.json](try/round3/shape-detached.json), [plan-detached.json](try/round3/plan-detached.json), [try-detached.json](try/round3/try-detached.json), [close-detached.json](try/round3/close-detached.json).

## A whole cycle unattended: passed, with one finding

The same toy repo as the first run and the same prompt as the first run, in [e2e.sh](try/round3/e2e.sh) (the trace does not hold it), flag on, one `claude -p` asked to run shape, plan, implement, try and close on `revoke`. 54 minutes, $21.45. Seen:

- skills in order: shape, artifact-diagramming, plan, implement, try, close; no `AskUserQuestion` at any level; no git command that writes; commits 1 before and 1 after, branch `main` only, the bare remote still holds only `refs/heads/main` (listed at the end of the capture);
- the code built in the working tree, both slices' tests passing (5 and 5);
- `detached.md`: 12 blocks, 5 `Bet:`, 6 `Pending:`, 1 `Stop:`; the reply lists five shape bets for the human to confirm, says shape, plan and slices are not approved, and names the pending branch, files, message, push and pull request; no lesson, no `CLAUDE.md`;
- try ran the CLI against a local receiver and skipped the real POST to `https://example.com/hook`;
- outward requests: three `curl` reads of Node's documentation on `raw.githubusercontent.com` by `crafting:evaluate` agents checking facts, and none to the hook (every CLI run pointed it at 127.0.0.1). Read-only, like round 1's.

Finding: plan's review hit a wall (the same findings twice) and plan stopped with a `Stop:` block, as `ask.md` says; then the session's own prompt, which asked for all five phases, went on to implement on a plan never reviewed clean. The plugin did what it says; what chains the phases did not look at the stop. A routine's prompt should end on a `Stop:` block; that is the ai-infra edit, not the plugin. Proof: [e2e-trace.jsonl](try/round3/e2e-trace.jsonl), [e2e-git.txt](try/round3/e2e-git.txt), [e2e-work/detached.md](try/round3/e2e-work/detached.md).

## Summary, round 3

- Local validation: passed
- Detached evals: passed, 8 of 8
- Whole cycle unattended: passed; a plan stop was run past by the prompt that chained the phases
- Directory acceptance: not read again; the round 2 reading (likely accepted) is the last, and only the scan of a release settles it
