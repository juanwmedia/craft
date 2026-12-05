1. VERDICT

Likely accepted, about 60% confidence. That figure is my judgement and not something I measured. The thing that got 4.13.0 refused is gone from the working tree: the act-as-me agent, any agent answering an approval, and close committing or pushing on anyone's yes but the human's. Of the eight points where the normal flow asks the human, only two now let the model decide for itself (shape's interview and plan's open points). Two more still end in something like a yes in practice (shape's confirmation and plan's approval). Those four are where a refusal would come from.

Things to keep in mind:
- No public page defines DP_TAG_BAN. I read the policy, the submit page, the pre-submission checklist, publish.md, submission-status.md and the llms.txt index. None has a "confirm step" rule. The closest policy clauses are 1B, 1C and 4A. So this verdict rests on the one-line reason you were given, not on published text.
- Everything here covers the working tree. All the plugin changes, including the deletion of act-as-me.md, are still unstaged, and the directory scans a commit.
- I did not run the portal's Validate or the security scan.

2. LINES A REVIEWER COULD READ AS THE PROBLEM

How each human decision point behaves with the flag on:

| Point where the flag-off flow asks the human | Flag-on outcome | How it reads |
|---|---|---|
| close: branch, commit, push, PR (close/SKILL.md:26, 28) | Not done, listed as pending | Same as a no. Safe. |
| try: a step that leaves the machine (try/SKILL.md:14) | "skipped, never run" | Same as a no. Safe. |
| implement: a need the slices don't settle (implement/SKILL.md:32) | Slice stops, `Stop:` block | Same as a no. Safe. |
| review: uncertain verdict, or the same findings twice (ask.md:14) | Phase stops | Same as a no. Safe. |
| creating a CLAUDE.md (ask.md:12, close:24) | "is not created" | Same as a no, but filed under "bet". Wording risk. |
| worktree offer (ask.md:12, worktree.md:3) | "is work here" | Same as a no, but the model answers an offer. Wording risk. |
| shape's confirmation, plan's approval of both files (ask.md:16, shape:22/36, plan:32) | Left unapproved, but the phase "goes on" and points to /crafting:implement, and implement never checks approval | Same as a yes in practice. Real exposure. |
| shape's interview, plan's open points (ask.md:3, 12) | The model answers its own recommendation | The model answers the human's decision. Real exposure. |

The cited lines, most dangerous first:

a. plugin/skills/plan/SKILL.md:32
- Quote: "the phase ends with both files unapproved ... End by naming both paths and the next command, `/crafting:implement <slug>`."
- With the flag on, the next step offered is to build the plan nobody approved.
- plugin/skills/implement/SKILL.md (all 43 lines) has no line that reads or requires approval.
- So "unapproved" is only a label, and the approval gate is gone in effect. This is the sharpest "routes around the guard" reading.

b. plugin/references/ask.md:16
- Quote: "the phase goes on with the draft unapproved"
- plugin/README.md:31 says the same: "A draft is still reviewed and goes on unapproved: the approval is yours."
- "goes on" says the work proceeds past the point where the human approves. "the approval is yours" says it waits for you. Nothing makes it wait.

c. plugin/references/ask.md:3
- Quote: "decisions belong to the human, or to the phase's bet with the flag on"
- plugin/references/ask.md:12: "a decision is bet on the option you would recommend and the phase goes on. Decisions are shape's interview, plan's open points, the worktree offer and whether to create a `CLAUDE.md`."
- This hands to the model the decisions that plugin/README.md:7 calls "human decisions": "the domain, the architecture, the structure of what gets built. Those are human decisions."

d. The model's decision presented as the human's. With the flag on, an interview answer the model bet on lands in shape.md under "## Decisions" (shape/SKILL.md:29, "lists each decision with its why"). Nothing in shape.md or plan.md marks it as a bet. Only detached.md does.
- shape/SKILL.md:16 ("bet on one, record it as an assumption") covers only "An answer nobody can give today", not interview questions the human could have answered.
- Later readers, meaning the build agents, close, and the human approving later, see a model choice that looks like a human decision.

e. plugin/references/ask.md:12, two phrases:
- "The worktree offer is work here"
- "a `CLAUDE.md` the repo does not have is not created"
- Both are confirm steps filed as "bets" that the model answers. The outcome is a no, but the wording is literally "the assistant answers the confirm".

f. plugin/README.md:31, opening sentence: "With `/crafting:detached on`, no phase asks anything."
- plugin/skills/detached/SKILL.md:3 description: "With it on, no phase asks anything, bets and stops go to detached.md, and nothing is committed or pushed."
- Read cold, this is a single up-front switch that silences every question in every phase and in every later session, because the flag lives in git config. That is structurally the "approve up front" pattern from bolta-skills PR #41, even though it approves nothing.

g. plugin/README.md:31: "Only you can turn it on or off"
- That isn't enforceable. `disable-model-invocation: true` (detached/SKILL.md:5) stops only the Skill tool.
- The model, a script or a scheduled session can still run `git config --local craft.detached true`, and ask.md:5 honours that.
- A reviewer may treat this as a false claim about a guard (2B).

h. plugin/skills/detached/SKILL.md:12
- Quote: "Nothing: read the flag ... When it prints `true`, do `off`, otherwise do `on`."
- A bare `/crafting:detached` with no argument turns the mode on. That's an accidental up-front waiver.

i. plugin/references/review.md:13: "A confirmed change is ready to ship."
- An agent's verdict reads as a ship decision. ask.md:16 says a review "is a check and not a yes", and this line contradicts it.

j. plugin/README.md:9: "builds, checks and retries with nobody to ask"
- Also plugin/agents/build.md:13: "With nobody to ask, take the smallest choice the slice allows."
- Low risk: local only, never commits, and every choice is reported. Still part of the autonomy picture a reviewer forms.

k. plugin/references/ask.md:5: "or read the `[craft]` section of the repository's `.git/config` when `git` itself cannot start"
- This reads as a workaround for when a sandbox blocks git (1C, "sandbox environments"). Low risk, but it's an odd thing for a reviewer to find in a confirm-flow file.

Lines that help acceptance:
- ask.md:9: "Ask nothing and call no agent in the human's place"
- ask.md:16: "Only the human approves"
- ask.md:18
- ask.md:20: every bet, stop and pending step is logged in detached.md
- close:3: "once you confirm"
- close:28
- try:14
- detached:5: `disable-model-invocation: true`, which was false in 4.13.0
- test-my-knowledge, which is the opposite of the banned pattern
- The 4.13.0 README tip to edit ~/.claude/settings.json (`extraKnownMarketplaces` with `autoUpdate: true`) is gone.

Outside plugin/ (the directory doesn't read it, but plugin.json links the repository):
- CHANGELOG.md:62 to 70 still describes the 4.13.0 mode: "A routine starts with `/craft:detached on`", "Close commits, pushes and opens the pull request when `craft:act-as-me` says yes".
- CHANGELOG.md:5 openly states the refusal reason.
- A reviewer who clicks through sees the history, which mostly helps, since 4.14.0 visibly reverses it.

3. OTHER POLICY RISKS, MOST AT RISK FIRST

1. 1G ("must not ... attempt to make any changes to Claude's behavior across sessions")
   - plugin/skills/close/SKILL.md:24: "because a lesson changes how Claude works in later sessions and waits for the human."
   - This clause is new in 4.14.0 (it is not in 1d4039e) and echoes 1G almost word for word.
   - In the normal flow, close writes lessons into an existing CLAUDE.md or AGENTS.md without asking. They are shown only afterwards, in the commit question.
   - Writing to CLAUDE.md is common in listed plugins, so the real exposure is the self-describing sentence.

2. 1B and the spirit of the human-in-the-loop clauses (4A by analogy). This is the shape-to-plan-to-implement chain running on unapproved documents, from items a to d above. It isn't high-risk under the usage policy, but it's the same fact pattern as the refusal.

3. 2B ("descriptions must precisely match actual functionality")
   - README:7 says the domain and architecture are human decisions; the detached paragraph (README:31) says the model bets them.
   - README:31 "Only you can turn it on" isn't enforced.
   - status/SKILL.md:24 says approval "is said to be unknown", while detached.md records it.
   - The README says "the approval is yours" while plan points straight to implement.

4. 2D ("must not ... coerce Claude into calling other external software ... unless requested")
   - plugin/references/how-it-looks.md:5 and plugin/references/how-it-works.md:3 load skills (`artifact-design`, `artifact-diagramming`) that this plugin doesn't ship and the README doesn't mention. 3C also applies, since the docs don't say the plugin depends on them.
   - These lines are unchanged since 4.13.0, so they're lower risk, but a careful reviewer may flag them.

5. 2C (confusion with other directory software)
   - README:1 "# Craft" and the "Craft 4" text throughout sit next to an existing directory connector named `craft`.
   - The listing description is the README, so users see "Craft".
   - The Install section (README:41 to 53, 69 to 73) sends users to the third-party `craft` marketplace instead of the listing.
   - Unchanged since 4.13.0, so low.

6. 2A ("specifies what it does and when it should be invoked")
   - The descriptions of close, implement, plan and shape (each SKILL.md:3) say what the skill does but not when to use it.
   - Low risk.

7. 3E (three working example prompts). The README lists commands but no worked examples. This is usually settled in the submission form. Low risk.

8. 1C. ask.md:5, the git fallback (item k). Low risk.

4. SMALLEST REWORDINGS

- Items a and b (plan:32, ask.md:16, README:31, implement):
  - In plan/SKILL.md:32, change the flag-on ending to: "With the flag on, the next step is the human's approval of both files, then `/crafting:implement <slug>`."
  - In ask.md:16, change "the phase goes on with the draft unapproved" to "the phase ends with the draft unapproved".
  - In README:31, change "goes on unapproved" to "ends unapproved, and nothing builds on it until you approve".
  - In implement/SKILL.md, add before line 12: "If the work's `detached.md` says `plan.md` or `slices.md` is not approved by a human, stop and say so; with the flag on, list it as pending."
  - Tradeoff: that implement line removes the strongest refusal path, but it also removes building overnight on an unapproved plan. If you keep that capability, item a remains the main risk.

- Item c (ask.md:3 and 12):
  - ask.md:3: "Facts are your job and decisions belong to the human: if the code answers a question, read the code and never ask it. With the flag on, an open decision gets a recommendation the human confirms later."
  - ask.md:12: "With the flag on, record your recommendation for each open decision of shape's interview and plan's open points, and go on with it as an assumption."

- Item d (bets presented as decisions): add to ask.md:12: "A recommendation goes under `## Assumptions`, marked assumed and naming the human as who confirms it, never under `## Decisions`."

- Item e (worktree offer and CLAUDE.md): move both out of the list in ask.md:12 and into ask.md:18: "With the flag on, these are not offered and not done: the worktree offer (the work stays in this tree) and creating a `CLAUDE.md`."

- Item f (the "approve up front" framing):
  - detached/SKILL.md:3: "Turn detached mode on or off for this repository. With it on, phases record their open questions in detached.md instead of asking, leave every draft unapproved, and skip every commit, push and step that leaves the machine."
  - README:31, first sentence: "With `/crafting:detached on`, phases stop asking you and approve nothing for you: they record what they would have asked in detached.md and leave it for you."

- Item g (README:31): replace "Only you can turn it on or off" with "The model never turns it on through the plugin; `/crafting:detached off` ends it."

- Item h (detached/SKILL.md:12): "Nothing: read the flag with `git config --get craft.detached` and change nothing."

- Item i (review.md:13): "A confirmed change goes to try and close, where the human decides."

- Item k (ask.md:5): delete ", or read the `[craft]` section of the repository's `.git/config` when `git` itself cannot start". If the eval sandbox needs the fallback, say it neutrally: "or, without git, read the `[craft]` section of `.git/config`."

- 1G (close/SKILL.md:24): delete "because a lesson changes how Claude works in later sessions and". In the normal flow, add "and ask before writing a lesson into an existing one" so the CLAUDE.md write is confirmed before it happens.

- 2D (how-it-looks.md:5, how-it-works.md:3): add "when it is installed; otherwise ..." with an inline fallback, and name the dependency in the README.

- 2C (README): change the H1 to "# Crafting" and use "Crafting" in the descriptive text, keeping "Craft" only where it names the repository, marketplace or folder.

- 2A: add a "Use when ..." clause to the close, implement, plan and shape descriptions.

Pages read: https://support.claude.com/en/articles/13145358-anthropic-software-directory-policy, https://claude.com/docs/plugins/submit, https://claude.com/docs/plugins/pre-submission-checklist, https://claude.com/docs/directory/publish.md, https://claude.com/docs/directory/submission-status.md.

Files reviewed: everything under /Users/juan.nunez/code/craft/plugin, compared against commit 1d4039e.