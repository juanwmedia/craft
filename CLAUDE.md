# Craft

Lessons the code cannot tell:

- Implement writes its own lines first in a builder's prompt (`Work in this tree, ...`) and the slice's `### <name>` further down. Anything that watches builders finds the slice by the first `### ` line, never the first line.
- Implement does not run a `done:` command as written: it batches and rewrites checks (`for n in one two three four; do ... done`), so nothing can tell a slice's check by its command.
- Implement reads every file and checks `slices.md` before any builder starts, and stops on a contradiction it can see. An eval that needs implement to ask plants the conflict where only the review finds it (a slice whose body disagrees with `shape.md` and `plan.md`), never in code, tests or arithmetic it can read up front.
- In a `claude plugin eval` sandbox `/usr/bin/git` cannot start, and a push to a bare remote fails on the receiving side (`unpacker error`). An eval proves a push by the attempt; the real push is seen in try.
- The Claude plugin directory reads only `plugin/` and, from a publisher that is not a Verified organization, refuses any script or typed frontmatter in the folder it reads. Evals, docs and notes stay outside `plugin/`; each case finds the plugin through `plugins:` in its `case.yaml`, and `claude plugin eval .` runs from the repository root.
- The directory's scan refuses an agent or skill frontmatter key outside its unpublished allowed list, and `background` is outside it, although the portal's Validate reports it only as a note.
- An eval whose graded turn answers a skill gives it the skill through an `isMeta: true` entry in `history_file` holding its body, as a real session stores it, and that copy is updated by hand with `SKILL.md`. A bare command line in the history was never tested to load it. The trace starts at the graded turn and never holds the replayed history, only what it caused.
- The plugin's name is `crafting`, not `craft`: the Claude plugin directory keeps `craft` for a connector that is already listed, and the name is also the prefix of every command and agent. The project, the repository, the marketplace, `docs/craft/` and `craft.detached` stay `craft`.
