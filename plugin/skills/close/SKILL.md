---
name: close
description: Reconcile the work's documents with what was built, then, once you confirm, commit and push it.
argument-hint: <slug>
disable-model-invocation: false
---

Close answers whether the work's documents still match what was built. It is the only step that opens a pull request, and outside a cloud session the only one that commits or pushes. It runs again every time the work changes.

Its input is what the human typed after the command, read as `${CLAUDE_PLUGIN_ROOT}/references/work.md` says. Its slices are in the work's `slices.md`, as `${CLAUDE_PLUGIN_ROOT}/references/slice.md` says.

The work's files are its folder and every file its slices list. What changed since the last close is what git shows uncommitted in them, or in a cloud session what `${CLAUDE_PLUGIN_ROOT}/references/cloud.md` says. With nothing changed, say there is nothing to close and stop.

Run every slice's check. If one fails, say which and stop without writing anything.

Then bring the documents up to date with the code:

- In `slices.md`, make the files each slice lists match the files it changed.
- In `shape.md`, mark each assumption tested, with the file and line where it works, or broken, with what it costs now.
- Redraw a drawing only when the mechanism or the look changed, as `${CLAUDE_PLUGIN_ROOT}/references/how-it-works.md` and `${CLAUDE_PLUGIN_ROOT}/references/how-it-looks.md` say.

Review every document that changed as `${CLAUDE_PLUGIN_ROOT}/references/review.md` says.

A lesson is what a model could not infer by itself, from an assumption that broke or a slice added while building. Write each one worth keeping in the repo's own instructions file for agents, in the style it already has. With none, ask whether to create one, as `${CLAUDE_PLUGIN_ROOT}/references/ask.md` says. With the flag on, no lesson is written and no file is created, an existing instructions file included, and each is listed as pending in the ending and in `detached.md`.

Before anything leaves this machine, ask once, as `${CLAUDE_PLUGIN_ROOT}/references/ask.md` says: the files to commit (the work's files, plus where a lesson went), the commit message (what changed and why), the branch, which is the current one unless that is the main branch or `develop`, where a new one is created and named as this session names its branches (the answer may name it), and whether to open a pull request when the branch has none. A yes creates the branch if one is needed, commits only those files, pushes (which updates the branch's pull request if it has one) and opens the pull request if asked.

With the flag on, ask nothing: create no branch, commit nothing and push nothing. End with the files to commit, the commit message, whether a new branch is needed and whether to open a pull request as pending, and append them to `detached.md` as a block with its why, as `${CLAUDE_PLUGIN_ROOT}/references/ask.md` says, in plain words, never as git commands.

With the flag off, end with what was committed, where it was pushed and the pull request if there is one. With the flag on, end with the pending list above and the lessons left pending instead. Both endings also say the assumptions that broke, and the flag-off ending the lessons written.
