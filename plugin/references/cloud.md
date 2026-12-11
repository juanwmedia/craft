# Cloud

A cloud session runs in a container that is thrown away with it, such as a Claude Code session in the browser, a cloud routine or a project thread; its own instructions say so. The next session starts from a fresh copy of the repository, so whatever a phase wrote and did not push is lost. Outside a cloud session nothing here applies.

## Finding the work

When the slug names no folder in this tree, bring the remote's branches up to date and look for the newest commit on any of its branches that touches the work's folder. When there is one, merge a branch that holds that commit into the current one: it is the work's own history, left by an earlier session. With none, the work is new.

## Keeping what a phase wrote

A phase that wrote or changed files ends by asking once, as `${CLAUDE_PLUGIN_ROOT}/references/ask.md` says, to commit them and push them to the current branch: the work's folder, and for implement the files its slices changed. The commit message is `<phase>(<slug>): ` and what the phase left. A yes commits only those files and pushes. A no leaves them in the tree and says they go when the session ends. Close keeps nothing this way: its own commit does, as its skill says.

With the flag on, nothing is committed or pushed: the commit is pending, as close's is.

## What close takes as changed

Close takes as changed what is uncommitted in the work's files plus what the commits since the last `close(<slug>): ` commit on this branch changed in them, or since the branch left the default branch when there is none. Close's own commit message starts with `close(<slug>): `.
