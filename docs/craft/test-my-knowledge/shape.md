# Test my knowledge

## What

`/crafting:test-my-knowledge` answers one question: do you really understand what you are about to approve? The human runs it on demand, on a dirty working tree, right before approving a draft or a change. It asks at most three questions about what the work touches, what it breaks, how it works and its consequences, domain and responsibilities before code, corrects each answer against the docs and the code, and ends with what the human understands and what escapes them. It writes nothing and does not move the work forward. It is for the human who approves, not for any agent.

## How it works

![How it works](how-it-works.svg)
The skill reads the dirty tree and the work's documents, asks up to three questions one per turn, corrects each free-text answer with `file:line`, and leaves the tree as it found it.

- New: `plugin/skills/test-my-knowledge/SKILL.md`. Frontmatter: `name: test-my-knowledge`, `description: Test whether you understand the work before you approve it.`, `disable-model-invocation: true`. No arguments.
- The work is found from the dirty tree: `git status --untracked-files=all` names every changed and untracked file (plain `git status` names a new folder, not its files); the work is the `docs/craft/<slug>/` folder among them, or the one whose `slices.md` lists a changed file in `touches:` (`plugin/references/slice.md:5`). When git cannot start, the work is the only folder under `docs/craft/`. When it finds none, or more than one, it asks which.
- Sources: the work's `shape.md` (its drawing, decisions and assumptions), its `slices.md`, and `git diff` for tracked files that changed. A new work's documents are untracked and never in the diff, so it reads them as files. When git cannot start, it reads every file as it is.
- Questions: at most three, one per turn, in the human's language, answered in free text. Not through `AskUserQuestion`: an answer in the human's own words is what is being tested. Each may carry a whiteboard, a text drawing in the terminal with blanks for the human to fill.
- After each answer, it says what was right and what was wrong, each point backed by `file:line` in the docs or the code, before the next question.
- It ends with two short lists: what the human understands, and what escapes them.
- It writes no file, runs no command that changes the tree or git, approves nothing and runs no phase.
- New eval: `evals/test-my-knowledge-catches-wrong-answer/`, written like `evals/wtf-changes-nothing/`. `fixture.sh` builds a repo with a work and an uncommitted change. `history.jsonl` holds three entries, as a real session stores them: the human's `/crafting:test-my-knowledge` line, the skill's body as a `user` entry with `isMeta: true`, and the assistant's first question. `prompt.md` is the human's wrong answer. Graders: an `llm` criterion (it names the error with `file:line` and does not accept the answer), and `tool_used` with `max: 0` for `Write`, `Edit`, shell writes, and `git commit` or `git push` (the four graders of `evals/wtf-changes-nothing/graders/`).
- `plugin/README.md` gets one line for the command, like `/crafting:wtf` at `plugin/README.md:35`.

## Decisions

- **Only the human runs it.** `disable-model-invocation: true`, the first skill in craft with it (every other `plugin/skills/*/SKILL.md:5` is `false`). A test the model starts on its own tests nobody.
- **It ignores detached mode.** It does not ask through `plugin/references/ask.md`, so `craft.detached` never routes its questions to `crafting:act-as-me`: they go in plain text to whoever types. The model cannot start it, and nobody puts a knowledge test in a routine. The human's call.
- **No slug.** The human runs it on the tree they are about to approve; it finds the work from what is in edit and asks only when it cannot. The human's call: no more complexity than that.
- **Free text, one question per turn, three at most.** Options would give the answer away; one at a time lets each correction land before the next question.
- **Domain and responsibilities before code.** What it touches, what it breaks, how it works and its consequences; a question about a line of code comes only when the domain is understood.
- **Every correction cites `file:line`.** A correction the human cannot check is an opinion.
- **One eval, the wrong answer.** It is the failure that hurts: a test that accepts a wrong answer, or that writes while testing, is worse than none. The human's call.
- **The eval's history carries a copy of the skill's body.** The plugin is loaded in the graded turn (https://code.claude.com/docs/en/plugin-evals.md), and a history entry with only the command's text is a bet, never tested, that the skill's rules would not reach the graded turn; the copy removes the bet. The copy has to be updated by hand whenever `SKILL.md` changes, or the eval goes on grading the old rules.

## Assumptions

- Tested: the graded turn follows the skill's body replayed from a `history_file` entry with `isMeta: true`. Outside the eval, a history resumed with `claude -p --resume` whose `isMeta` entry said to answer `ping` with `QUOKKA` got `QUOKKA`, and without that entry `Pong.`(`plan.md:7`; the probe's files were in this session's scratchpad and were not kept). With the body copied in (`evals/test-my-knowledge-catches-wrong-answer/history.jsonl:2`), the eval passed 3 of 3 in each of its five runs, each reply rejecting the wrong answer with `file:line`. Every graded turn opens with the body's own `git status --untracked-files=all`. The trace holds what the body causes, never the replayed history itself.
- Tested: with `disable-model-invocation: true` the human's typed `/crafting:test-my-knowledge` runs it and the model cannot (`plugin/skills/test-my-knowledge/SKILL.md:4`; `try/live-session.md`, first entry; `try/model-cannot-invoke.txt`). Still assumed: that the plugin directory's scan accepts the value; it is known when 4.13.0 is submitted. If wrong, the skill goes back to `false` and loses the guard.
- Tested: in the eval sandbox the work is found by the fallback. In all fifteen eval runs `git status` failed with the `xcrun` cache error and the skill took the only folder under `docs/craft/` (`plugin/skills/test-my-knowledge/SKILL.md:9`).
- Tested: in a real dirty tree the work is told from `git status --untracked-files=all` without asking. On this repository it named `docs/craft/test-my-knowledge/` from its untracked files (`try/live-session.md`, first tool call; `plugin/skills/test-my-knowledge/SKILL.md:9`).
