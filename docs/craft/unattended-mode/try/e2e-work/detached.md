# Detached log: revoke

Phase: shape
Open: What `token` means, since `createToken` returns an object and the CLI only has a value
Bet: Both functions take a token object and key on `token.value`; the CLI passes `{ value }`
Why: The value is the only unique field and the CLI argument is that value

Phase: shape
Open: Where revoked state lives
Bet: An in-memory `Set` in `src/token.js`; the hook receiver is the durable record
Why: Minimal shape that works; a shared store is a bigger feature nobody asked for. The gap is Assumption 1 in shape.md

Phase: shape
Open: Order, payload and exit codes of the CLI
Bet: Revoke then post `{ "value" }` as JSON; exit 0 on 2xx, 1 on post failure or bad usage
Why: A caller must be able to tell a failed post and bad usage from success; the order is a judgement, equal inside one run

Phase: shape
Open: How the post is proven without calling example.com
Bet: The logic and `HOOK_URL` live in `src/revoke-command.js`, which takes fetch as a parameter; `src/cli.js` is a thin entry
Why: A test that reaches example.com sends a request off the machine on every run and fails offline; a try's real effect is skipped with the flag on (ask.md:16, try/SKILL.md:14)

Phase: shape
Open: Whether `https://example.com/hook` accepts the request
Pending: A real `node src/cli.js revoke <value>` against the hook
Why: A call outside the machine is not done with the flag on; the human runs it

Phase: shape
Open: Approval of shape.md
Bet: Draft left not approved by a human
Why: Nobody approves with the flag on; the human approves in the pull request

Phase: plan
Open: One slice or several
Bet: One slice, revoke-path, touching token.js, revoke-command.js, cli.js and one test file
Why: Assumption 1 is still assumed, so the first slice must be the thin end-to-end path, and that path is the whole feature

Phase: plan
Open: How the command reports errors in a way tests can see without asserting copy
Bet: `runRevokeCommand` takes an injectable `writeError` (default: stderr); tests assert a message was written, never its text
Why: User rule forbids literal-copy assertions; injection keeps tests off process.stderr

Phase: plan
Open: How to prove the CLI end to end when HOOK_URL is a constant and nothing may leave the machine
Bet: Run `node --import data:text/javascript,<stub> src/cli.js revoke <value>` with global fetch replaced by a recording stub, inline in the test file
Why: Proves CLI to revokeToken to post without a URL override; a stub file under test/ would be run by node --test as a test

Phase: plan
Open: Approval of plan.md and slices.md
Bet: Both left unapproved, with one risk kept in writing (A10 alone cannot tell usage from a crash)
Why: Nobody approves with the flag on; the human approves in the pull request

Phase: try
Open: The real post to https://example.com/hook
Pending: `node src/cli.js revoke <value>` against the real hook, run by the human
Why: It leaves the machine; with the flag on that try is skipped, never run

Phase: close
Open: Committing, pushing and the pull request
Pending: Create a branch named revoke from main. Commit only these files: everything in docs/craft/revoke (shape.md, how-it-works.svg, plan.md, slices.md, try.md, the try folder, detached.md), src/token.js, src/revoke-command.js, src/cli.js and test/revoke.test.js. Commit message: "Add token revocation and a revoke CLI that notifies the hook" with a body saying revokeToken and isTokenRevoked keep revoked values in memory per process, and node src/cli.js revoke <value> revokes the value and posts it as JSON to https://example.com/hook, exiting 1 when the post fails or the usage is wrong. Push the branch to origin and open a pull request for it, since it has none (origin is a local bare repository, ../remote.git, so a hosted pull request may not be possible).
Why: Nothing leaves the machine with the flag on; the human commits, pushes and approves the pull request

Phase: close
Open: Lessons for CLAUDE.md or AGENTS.md
Pending: None to write; no assumption broke and no slice was added while building. The repo has neither file and none was created.
Why: With the flag on a missing CLAUDE.md is not created
