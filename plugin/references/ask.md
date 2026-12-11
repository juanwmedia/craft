# Ask

Facts are your job and decisions belong to the human: if the code answers a question, read the code and never ask it. With the flag on, some are bet and left for the human to confirm, as below.

When the phase starts, read the key `craft.detached` once from this repository's local git configuration, with git or, when git itself cannot start, from the file where git keeps it.

| The flag | Who answers | What you do |
|---|---|---|
| `true` | Nobody | Ask nothing and call no agent in the human's place: bet, stop, leave unapproved or leave pending, as below |
| Anything else, or no key | The human | Every question that can be answered now with the session's own tool for asking the human (`AskUserQuestion` where it exists), in as many calls as it takes, your recommendation first; with no such tool, in the way this session reaches the human; only a trivial yes or no goes in plain text |

With the flag on, a decision is bet on the option you would recommend and the phase goes on. Only two kinds are bet: shape's interview and plan's open points. A bet is never written as a decision: in `shape.md` it goes under `## Assumptions`, marked assumed and naming the human as who confirms it, and in `plan.md` it is said to be assumed, with the human as who confirms it.

With the flag on, these are not done: the worktree offer (the work stays in this tree), creating an instructions file for agents the repo does not have (its lesson is listed as pending), and a step on git or outside the machine, such as close's branch, commit, push and pull request or a try's real effect, which is listed as pending in the phase's last message.

With the flag on, stop with the state written and name what is open, for each of these: a need implement would hand to the human, which stops that slice; review's uncertain verdict and the same findings twice, which stop the phase.

With the flag on, an approval is given by nobody: shape's confirmation and plan's approval of both files. The draft still goes through its review as `${CLAUDE_PLUGIN_ROOT}/references/review.md` says, which is a check and not a yes, and the phase ends with the draft unapproved, says so in its last message and names no next command. Only the human approves; the drafts stay unapproved until they say so.

With the flag on, append one block to `detached.md` in the work's folder, created with the folder, for every bet, stop, unapproved draft and pending step: each block carries four labelled lines: `Phase:`, `Open:`, `Bet:` or `Stop:` (a pending step uses `Pending:`, and an unapproved draft always uses `Pending:`, never `Bet:`), and `Why:`, which is never left out.

With more than one work open, name its slug in every question.
