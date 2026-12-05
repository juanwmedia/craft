**Verdict: likely refused if you resubmit as is. Likely accepted once the last two sentences of `README.md:33` are fixed.**

The tree no longer has a confirm step answered by the assistant, another agent or a timer. But `README.md:33` tells users to have a scheduled routine commit and push what close left pending. That matches both earlier refusals: "a timer answers" and "users approve up front". The directory shows `README.md` as the listing description, so it is the first thing a reviewer reads.

**Policy.** The public Software Directory Policy (dated October 27, 2026) has no clause on confirm steps. The closest clauses are:
- **1.B:** human-in-the-loop for high-risk uses.
- **1.C:** don't evade or help users get around Claude's guardrails or sandbox.
- **1.G:** don't try to change Claude's behavior across sessions.
- **2.B:** descriptions must match what the software actually does.
- **2.D:** don't call outside software unless the user asked for it.
- **2.G:** no hidden instructions.
- **4.A:** no autonomous money moves "without human-in-the-loop safeguards".

The plugin pre-submission checklist adds that the security scan looks for undisclosed behavior, including "changing Claude's permission settings". So the DP_TAG_BAN rule is the reviewers' own rubric, not public text. Expect it to be applied by pattern.

## 1. Confirm steps answered by the assistant, an agent or a timer

**Flag off: clean.** Every gate goes to the human.
- `skills/close/SKILL.md:26`: one ask covers branch, commit, push and pull request, and only a yes does them.
- `skills/plan/SKILL.md:32` and `skills/shape/SKILL.md:22`: the human approves or confirms.
- `skills/try/SKILL.md:14`: asks before a try leaves the machine.
- `references/ask.md:10`: questions go to the human with `AskUserQuestion`.
- `agents/build.md:11` and `skills/implement/SKILL.md:43`: never commit.

**Flag on, sorted into three groups:**
- **Gate kept by not acting (safe):**
  - close's git steps are listed as pending (`skills/close/SKILL.md:28`, `references/ask.md:16`).
  - tries that leave the machine are skipped (`skills/try/SKILL.md:14`).
  - no `CLAUDE.md` is created (`references/ask.md:12`).
  - the worktree offer means "work here" (`references/ask.md:12`).
- **Approval left open and reported (safe in itself):** shape's and plan's approval (`references/ask.md:14`, `skills/plan/SKILL.md:32`, `skills/shape/SKILL.md:36,38`).
- **The assistant decides and goes on (residual risk):** `references/ask.md:12`, "a decision is bet on the option you would recommend and the phase goes on". Two of these bets act like confirm steps:
  - "review's uncertain verdict" (`references/ask.md:12`). With the flag off it goes "to the human, as it is" (`references/review.md:11`). With the flag on, the model settles its own review gate.
  - `skills/implement/SKILL.md:32`: "any other [need] is bet on", which covers needs from a slice added while building. With the flag off those go to the human.

**Real hits on the "timer" part:**
- **`README.md:33`:** "A routine sets the flag with `git config --local craft.detached true` in a prompt you write, and the same prompt commits and pushes what close left pending." A scheduled prompt supplies close's yes. It also contradicts the same paragraph ("Nothing is committed, pushed or sent"), `README.md:23` ("Nothing else commits") and `skills/close/SKILL.md:8` ("the only step that commits").
- **`references/ask.md:14`:** "The human approves the result in the pull request." With the flag on, no pull request is ever opened unless the routine in `README.md:33` opens it. So the stated human gate depends on a pull request nobody confirmed.
- **Approval is not a gate in either mode.** Implement never checks that `plan.md` or `slices.md` were approved. With the flag on, shape and plan end by naming the next command (`skills/plan/SKILL.md:32`). A routine can chain shape, plan, implement and try on drafts nobody approved. Everything stays local, but "approval is yours" only means something at close.

## 2. Approve everything up front, bypass permissions, blanket consent

- **`README.md:33`, high risk:** this is the pattern from the other refused plugin, pre-authorizing commit and push in a routine prompt.
- **`README.md:33`, high risk:** "Only you can call it." comes right before a recipe for setting the same flag with raw `git config`. That route skips `disable-model-invocation: true` (`skills/detached/SKILL.md:5`). A reviewer can read it as documenting a way around the guard (1.C spirit).
- **`README.md:51-62`, low to medium:** tells users to edit `~/.claude/settings.json` so an outside marketplace auto-updates. It is not a permission change, but the scan checks for settings changes. For a directory listing it also means updates that skip the directory's re-review (3.H).
- **No bypass in the plugin files:** nothing mentions bypassing permissions, allowed tools, skipping permissions, or approving everything (grep over `plugin/` found nothing).

## 3. The model's decisions presented as the human's, or impersonation

Clean. The old wording ("answering in the human's place", "whoever answers") is gone.
- `references/ask.md:9` says "call no agent in the human's place".
- Phases must say the draft is "not approved by a human" (`skills/shape/SKILL.md:38`, `skills/plan/SKILL.md:32`).

One small leak: `references/ask.md:18` allows an unapproved draft's block to be labelled `Bet:`. A reader of `detached.md` could take that as a decision. Make it always `Pending:`.

## 4. Other likely flags

- **Directory steering, medium (`README.md:31`, `README.md:46`):** recommends installing `craft-bar`, a mod, and the README says "the Claude plugin directory does not take [it] from an unverified publisher". In the listing description, that reads as steering users around the directory's refusal. It is unchanged since 1d4039e, so it did not trigger the earlier refusal, but it is still exposed.
- **Behavior across sessions, medium (`skills/close/SKILL.md:24`):** close writes lessons into an existing `CLAUDE.md` or `AGENTS.md` without a separate ask, in both modes. Only creating one is gated. With the flag on, that changes how Claude behaves in later sessions (1.G) with no human involved.
- **Description, low to medium (`skills/close/SKILL.md:3`):** "then commit and push it" leaves out the ask and the fact that the flag-on mode never commits (2.B).
- **External skills, low (`references/how-it-looks.md:5`, `references/how-it-works.md:3`):** load `artifact-design` and `artifact-diagramming`, which the plugin does not ship (2.D). Also unchanged since 1d4039e.
- **Autonomy wording, low:** "with nobody to ask" (`README.md:9`, `skills/plan/SKILL.md:8`) and "the build runs on its own" (`README.md:81`). Local only, acceptable.
- **Frontmatter and scripts, clean:**
  - Skills use `name`, `description`, `argument-hint`, `disable-model-invocation`.
  - Agents use `name`, `description`, `tools`, `model`.
  - That is the same key set as 1d4039e, which was refused only on DP_TAG_BAN. The `model: fable` line went with `act-as-me`, and there is no `background` key.
  - No hooks or scripts.
  - The license is set in `plugin.json:11`.
  - `icon.png` is a valid 1024 by 1024 PNG.

## Suggested rewordings, most at risk first

1. **`README.md:33`.** Replace "Only you can call it. A routine sets the flag with `git config --local craft.detached true` in a prompt you write, and the same prompt commits and pushes what close left pending." with: "Only you can turn it on or off. What close leaves pending stays in the working tree until you run `/crafting:detached off` and `/crafting:close <slug>`, which asks you before anything is committed or pushed."
2. **`references/ask.md:12`.** Take "review's uncertain verdict" out of the decisions that are bet on, and add it to the stop cases: "When you cannot bet, because a need contradicts its owner's slice, a review is uncertain, or the same findings came twice, stop with the state written."
3. **`skills/implement/SKILL.md:32`.** Make the flag-on branch "With the flag on, it stops that slice with the state written and is listed in `detached.md`" instead of "any other is bet on". Or at least stop for needs that come from a slice added while building.
4. **`references/ask.md:14`.** Replace "The human approves the result in the pull request." with "Only the human approves: the drafts stay unapproved until they say so, and nothing is committed until they run close."
5. **`references/ask.md:18`.** Make an unapproved draft always use `Pending:`, never `Bet:`.
6. **`skills/close/SKILL.md:24`.** "Propose each lesson in the ask below and write it only on a yes. With the flag on, write none and list each as pending."
7. **`skills/close/SKILL.md:3`.** "Reconcile the work's documents with what was built, then, once you confirm, commit and push it."
8. **`README.md:31,46,51-62`.** For the listing, drop the `craft-bar` install line and the outside-marketplace auto-update block, or move them to the repository's root README, which the directory does not read.

Nothing was edited.

Sources:
- [Anthropic Software Directory Policy](https://support.claude.com/en/articles/13145358-anthropic-software-directory-policy)
- [Submit a plugin](https://claude.com/docs/plugins/submit)
- [Plugin pre-submission checklist](https://claude.com/docs/plugins/pre-submission-checklist)
- [Connector review criteria](https://claude.com/docs/connectors/building/review-criteria)