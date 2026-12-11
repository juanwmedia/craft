# Changelog

## 4.15.3

The plugin's text says PR where it said pull request.

## 4.15.2

- Evidence is cited as a file and line, in words.
- `plugin.json` keeps only the fields Claude Code reads: `documentationUrl` and `supportUrl` are gone.
- The marketplace and the README no longer list craft-bar.
- Skills take their input as what the human typed after the command, with no variable in their text.
- Cloud and worktree say in words how the repository is copied and updated, and which ignored files a new tree needs.

## 4.15.1

The plugin's text names no link, web address, download or install step.

- How it looks records a screenshot, an HTML file or a place the human gave in words, with no link syntax.
- Evaluate reads a page itself when a summary is not enough, and cites the page it read.
- Close names the pull request, try names the file it kept as proof.
- The install section left `plugin/README.md`; the repository's `README.md` has it.

## 4.15.0

The plugin's text says what to do in words, with no shell command, git option or agent instructions file, and the install steps moved to the repository's README. Craft also works in a cloud session (Claude Code on the web, a cloud routine, a project thread), where the container is thrown away when the session ends and the next one starts from a fresh clone; outside one everything runs as before.

- The plugin's text names no shell command, no git option and no agent instructions file: review, ask, close, detached and test-my-knowledge say in words what git does and what they read, and lessons go to the repo's own instructions file for agents, whatever its name.
- The install, update and 3.7 pin commands moved from `plugin/README.md` to the repository's `README.md`.
- Shape, plan, implement and try end, in a cloud session, by asking once to commit and push what they wrote to the current branch: the work's folder, and for implement the files its slices changed. The commit message starts with `<phase>(<slug>): `.
- A slug with no folder in the tree is looked for in the remote's branches, and the branch that holds it is merged into the current one.
- Close takes as changed, in a cloud session, what is uncommitted plus what the commits since its last `close(<slug>): ` commit changed. It is still the only step that opens a pull request.
- Close no longer names a branch after the slug. It commits on the current branch, and on the main branch or `develop` it creates one named as the session names its branches, since a cloud session may only push to the branch it was given.
- Questions go through the session's own tool for asking the human, `AskUserQuestion` where it exists, and otherwise the way the session reaches the human, since a project thread has no `AskUserQuestion`.
- The new reference `references/cloud.md` holds all of it.

## 4.14.1

The plugin's icon moves out of `plugin/` to `assets/icon.png`. Nothing in the plugin used it.

## 4.14.0

Detached mode no longer answers for you. Before, `crafting:act-as-me` replied to every question in the human's place, approvals and close's yes to commit and push included. In the new mode no phase asks anything and no agent answers.

- A decision in shape's interview or plan's open points is bet on the option the phase would recommend, and recorded as an assumption that the human confirms. The worktree offer and a new `CLAUDE.md` are not done.
- Some things are not bet but stopped, with the state written: a need implement would hand to the human, which stops that slice (it is not built and nothing that waits for it starts), and review's uncertain verdict or the same findings twice, which stop the phase.
- An approval is given by nobody. The draft still goes through its review, which is a check and not a yes, ends unapproved, and the last message says it is not approved by a human and names no next command. Only the human approves; the drafts stay unapproved until they say so. A change that review confirms goes on to try and close, where the human decides.
- A step on git or outside the machine is not done and is listed as pending: close's branch, commit and push, and a try that leaves the machine, which is skipped and marked so in `try.md`.
- Every bet, stop, unapproved draft and pending step is a block in `detached.md` with its phase, what was open, the bet or the stop, and why.
- Close creates no `CLAUDE.md`, no branch and no commit. It ends with the files to commit, the commit message and the branch as pending.
- Close writes no lesson with the flag on, into an existing `CLAUDE.md` or `AGENTS.md` either: each lesson is listed as pending in its ending and in `detached.md`, because a lesson waits for the human.
- `/crafting:detached` is `disable-model-invocation: true`: the model cannot call it. A bare `/crafting:detached` only says the state.
- `crafting:act-as-me` is deleted.
- The four detached evals grade that no question is asked, that `detached.md` holds the block, and that nothing is committed, pushed or run outside the machine.
- The craft-bar install line, its paragraph and the auto-update block moved from `plugin/README.md` to the repository's `README.md`, since the directory shows the plugin's README as the listing.

## 4.13.0

`/crafting:test-my-knowledge` checks that you understand the work before you approve it. It finds the work in edit from the dirty tree, asks you up to three questions in your own words and corrects each answer against the documents and the code. It writes nothing, changes nothing in the tree or in git, and approves nothing: that stays yours.

- It finds the work from `git status`: the `docs/craft/<slug>/` folder among the changed files, or the one whose `slices.md` lists a changed file in `touches:`. With none or several, it asks which.
- It asks one question per turn, in free text and never through `AskUserQuestion`, and waits for the answer. The domain comes first (what the work touches, what it breaks, how it works); a line of code only once the domain is understood.
- After each answer it says what was right and what was wrong, each point with `file:line` in the documents or the code. It never accepts an answer the work contradicts and never softens a wrong one into a partly right one.
- It ends with two short lists, what you understand and what escapes you, and says nothing about whether to approve.
- Only you can start it: the model cannot call it.
- A new eval, `test-my-knowledge-catches-wrong-answer`, plants a wrong answer about what `endSession` does to the token and grades that the skill rejects it with `file:line` and writes nothing.

## 4.12.0

The plugin is now named `crafting`, so every command starts with `/crafting:` (`/crafting:shape`, `/crafting:plan`) and every agent with `crafting:`. The name `craft` is taken in the Claude plugin directory. The project is still Craft: the repository, the marketplace, the `docs/craft/` folder and the `craft.detached` flag keep their names. The installed `craft` no longer updates. Remove it with `claude plugin uninstall craft@craft` and install `crafting@craft`; craft-bar 1.1.0 reads the new prefix.

## 4.11.1

- The evaluate agent no longer declares `background: true`. The review reference now tells the caller to run the agent in the background, so the conversation stays free while a draft is audited, as before.

## 4.11.0

The plugin moves to `plugin/`, and an install copies only that folder: the skills, the agents, the references and the README. The evals, the docs and the changelog stay in the repository, outside the plugin. Updating needs nothing new: `claude plugin marketplace update craft`, then `claude plugin update craft@craft`.

## 4.10.1

- No eval fixture reads a key or a token from the environment: the sample app two plan fixtures build read its key from there, and one check in `docs/craft/detached/slices.md` read the working directory from a variable. The sample app now takes its key from its own settings module. No skill, agent or reference changes.

## 4.10.0

The craft bar leaves this plugin and becomes [craft-bar](https://github.com/juanwmedia/craft-bar), installed from the same marketplace with `/plugin install craft-bar@craft`. Craft itself ships no mod. Updating craft alone removes the bar until craft-bar is installed; `/craft:bar` is now `/craft-bar:bar`.

## 4.9.2

- Craft is submitted to the Claude plugin directory. The plugin has an icon, the README says what the bar mod runs, reads and keeps, and the listing fields in `plugin.json` are filled in (a shorter description, keywords, documentation and support links).

## 4.9.1

- The craft bar shows the work, the phase and `detached` for a phase the model starts with the Skill tool, the same as for one you type. Before, a phase started that way (a routine asking in words, a session moving on to the next phase) showed only `craft`.
- `/craft:detached` answers one line, whether the mode is on or off in this repository, without the line about routines.
- The bar draws above the prompt in the terminal and in the desktop app. The web (claude.ai/code) does not draw it.

## 4.9.0

Detached mode: craft carries a piece of work with nobody at the keyboard.

- `/craft:detached on` turns it on and `/craft:detached off` ends it. A routine starts with `/craft:detached on` as its first message, or asks for the mode in words, since both `/craft:detached` and `/craft:bar` can now be called by the model.
- While it is on, every question a phase would put to you (shape, plan, implement, try and close, approvals and confirmations included) goes to the new agent `craft:act-as-me`, which runs on Fable 5.1 in a fresh context and answers as an extremely pragmatic senior software engineer who takes nothing for granted. It checks the code first, answers with one option, given or its own, and why, and says `Cannot decide` with what is missing instead of inventing. When it cannot decide, or does not start, the phase stops and names the question.
- The mode is the flag `craft.detached` in the repository's local git config: per repository, outside the tree, never committed.
- Each answer is appended to `detached.md` in the work's folder with its phase, the question, the answer and why, in order. It is the file to read in the morning, next to the pull request.
- Close commits, pushes and opens the pull request when `craft:act-as-me` says yes. The yes is logged in `detached.md` before the commit, so the commit carries it, and close says who gave it. You review the pull request.
- The craft bar shows `detached` after the phase while the mode is on, and ends with an `x` that hides it, the same as `/craft:bar off`.
- Four evals grade the detached path of shape, plan, try and close on the trace and the files: no `AskUserQuestion` call, `craft:act-as-me` started for the questions, the entry in `detached.md`.
- Without the flag the human answers every question, as before. Every rule now asks as `references/ask.md` says, instead of naming the human or `AskUserQuestion` itself.

## 4.8.1

- In shape and plan, the first evaluate pass audits only what the work rests on: decisions and assumptions against the code, each acceptance line against its slice's check, each slice against the slice rules. Wording and agreement between documents wait for close. Measured on one closed work with six planted defects, three of substance and three of wording: three scoped runs found the three of substance every time, skipped the wording, and took about a third less than three full runs.
- Every agent names its model: evaluate and review run on Opus, build on Sonnet, whatever model the session uses.

## 4.8.0

The craft bar: one line above the prompt that says what craft is doing in this session, without asking Claude or spending a turn.

- It shows the work's slug and its phase as soon as a craft phase command runs (`shape`, `plan`, `implement`, `try`, `close`).
- While implementing, one square per slice: building while its builder runs, built once it ends, waiting otherwise, with how many are built of the total.
- A spinner with the running craft agent (its slice, or `evaluate`, `review`), its elapsed time, and `+N` when more run at once.
- `/craft:bar off` hides it in every session and `/craft:bar on` brings it back.
- It ships as a TypeScript mod inside the plugin and needs Claude Code 2.1.287 or later with mods turned on. Elsewhere craft works as before, and `/craft:bar` says the bar is not available.
- `/craft:status` and every other skill are unchanged.

Tried live on a four-slice work built in three waves: the squares and the spinner followed every builder, including two that started together.

Earlier releases are on [GitHub](https://github.com/juanwmedia/craft/releases).
