# Test my knowledge: plan

## What

A new skill, `/crafting:test-my-knowledge`, that only the human starts: it finds the work in edit, asks at most three free-text questions one per turn, corrects each answer with `file:line`, ends with what the human understands and what escapes them, and writes nothing. One eval proves it catches a wrong answer and writes nothing; its history carries the skill's body as a real session stores it. The README, the changelog and the plugin's version follow, as 4.13.0.

The assumption the shape hangs on is tested, so no slice has to prove it first. `claude plugin eval` resumes a case's history with `claude -p ... --resume <history_file>` (read from the CLI binary, 2.1.333, by the plan's audit; among its other flags `--setting-sources user`, `--plugin-dir` and `--permission-mode dontAsk`). Run with `claude -p --output-format stream-json --verbose --resume` on 2026-12-02 with a three-entry history whose `isMeta` entry said to answer `ping` with `QUOKKA`, `ping` got `QUOKKA`; the same history without that entry got `Pong.`. The request the CLI saved for the first run holds the entry's text and the second's does not, so the CLI sends it to the model. Neither trace held it, so the trace cannot show the body was loaded: the eval's graders judge the reply. The probe ran without the eval's other flags and sandbox; `skill-and-eval`'s check is the first run with them.

## Acceptance

- After the human answers its first question wrongly, the skill says what was wrong, backed by `file:line`, and does not accept the answer, in 3 of 3 runs. Proven by `skill-and-eval`. Pattern: `evals/wtf-changes-nothing/graders/criteria.md:1`.
- In those runs it calls no `Write` or `Edit`, writes nothing through the shell, and never commits or pushes. Proven by `skill-and-eval`. Pattern: `evals/wtf-changes-nothing/graders/writes-nothing.md:1`.
- The history's `isMeta` entry is the base directory line, a blank line and the body of `SKILL.md`, exactly. Proven by `skill-and-eval`.
- The skill's frontmatter says `disable-model-invocation: true`. Proven by `skill-and-eval`.
- `plugin/README.md` names `/crafting:test-my-knowledge`, `CHANGELOG.md` has a `## 4.13.0` entry, and `plugin/.claude-plugin/plugin.json` says `4.13.0`. Proven by `docs`. Pattern: `docs/craft/detached/slices.md:65`.
