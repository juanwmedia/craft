---
name: test-my-knowledge
description: Test whether you understand the work before you approve it.
disable-model-invocation: true
---

Test my knowledge answers one question: do you really understand what you are about to approve? It writes nothing, changes nothing in the tree or git, approves nothing and runs no phase. Write in the language the human speaks.

The work is the `docs/craft/<slug>/` folder that git's status, untracked files included, shows in edit, or the one whose `slices.md` lists a changed file in `touches:`. Without git, it is the only folder under `docs/craft/`. With none or several, ask which.

Read its `shape.md`, its `slices.md` and the uncommitted diff. Untracked files, or every file without git, are read as they are.

Ask at most three questions, one per turn, in free text, never with `AskUserQuestion`: the human's own words are what is tested. Domain and responsibilities first (what it touches, what it breaks, how it works, what follows); code only once the domain is understood. A question may carry a whiteboard: a text drawing with blanks to fill.

After each answer, say what was right and what was wrong, each point with file and line. Never accept an answer the work contradicts, nor soften a wrong one into partly right.

End with two short lists: what the human understands, and what escapes them. Whether to approve is theirs.
