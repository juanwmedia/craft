# Test my knowledge: try

To run it: nothing to build. The plugin in the working tree was loaded with `claude --plugin-dir ./plugin`, because the installed `crafting` is 4.12.0 and has no skill. The `SKILL.md` body was slimmed to 203 words before the live run, at the human's request; its eval passed 3 of 3 again after that (`1`, `in sync`, `3/3`).

## Only a typed command starts it: passed

A headless session with `--plugin-dir` listed `crafting:test-my-knowledge` among its commands. Asked to run it with the Skill tool, the model made no tool call and answered that the skill is not in its list. Proof: [model-cannot-invoke.txt](try/model-cannot-invoke.txt).

In the live session the human typed `/crafting:test-my-knowledge` and it started. Proof: [live-session.md](try/live-session.md), first entry.

## It finds the work from the real dirty tree: passed

On this repository, with the work's own files uncommitted and untracked, it ran `git status --untracked-files=all` and named `docs/craft/test-my-knowledge/` as the work without asking. Proof: [live-session.md](try/live-session.md), its first reply and its first tool call.

## It runs the whole loop with a person: passed, with one overstatement

Three questions, one per turn, each answered by the human in free text and each with a whiteboard of blanks to fill (who can start it and where detached sends its questions, then the history copy, then how the work is found). After each answer it split what was right from what was wrong with `file:line`, rejected the wrong parts (detached does not stop the human from typing it; rule 1 does not match the fixture), counted "I do not understand it" as not understood, and ended with what the human understands and what escapes them, leaving approval to the human. The human said in the session that ran try that it works very well. Proof: [live-session.md](try/live-session.md).

One overstatement, accepted by the human: in the third answer it said the `touches:` rule is the one that finds the work in the eval (`try/live-session.md:115`). In every eval run git fails and the only folder under `docs/craft/` finds it; `shape.md` then left the path open, and the skill stated it as settled. The session's own remarks that A was not yet proven (`try/live-session.md:35`) predate this try, which proves it.

## It writes nothing: passed

The session used only `Bash`, four times, all reads (`git status`, `git diff`, `cat`, `grep`, `ls`). Outside `try/`, the listing of `git status --porcelain --untracked-files=all`, the hash of `git diff` and the hash of every untracked file were the same before and after. Proof: [git-before.txt](try/git-before.txt), [git-after.txt](try/git-after.txt).
