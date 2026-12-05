# revoke

## What

A token made by `createToken` can be revoked. `revokeToken(token)` marks it revoked and `isTokenRevoked(token)` says whether it is. An operator revokes one from the terminal with `node src/cli.js revoke <value>`, which also posts the revocation to `https://example.com/hook` so the system behind the hook learns of it. For code that checks tokens, and for the operator who kills a leaked one.

## How it works

![How it works](how-it-works.svg)

The CLI revokes the value in a set that lives only in its own process, then posts it to the hook, which Assumption 1 bets is the durable record.

## Decisions

1. **A token is keyed by its `value`.** `revokeToken` and `isTokenRevoked` (both new, exported from `src/token.js`) take a token object and read `token.value`; the CLI only has the value, so it passes `{ value }`. Why: `createToken` returns `{ email, value, expiresInMinutes }` (`src/token.js:3`), the value is the only unique part, and the CLI argument is that value.
2. **Revoked values live in an in-memory `Set` inside `src/token.js`.** No file, no database. Why: the minimal shape that makes `isTokenRevoked` work in one process; nothing in the repo persists anything today. The cost is stated in Assumption 1.
3. **The CLI revokes first, then posts.** Why: a judgement. Inside one run either order ends the same, since the `Set.add` cannot fail (Decision 2); revoke first so the post reports something already done. Risk: in a process that outlives the call (a test, later a server) the token stays revoked when the post fails; that is the intended outcome; the tests assert it for a non-2xx answer (`test/revoke.test.js:87`), not for a rejected fetch, which runs the same revoke line first (`src/revoke-command.js:17`).
4. **Payload is JSON `{ "value": "<value>" }`, sent with `POST` and `Content-Type: application/json`.** Why: the value is all the CLI knows; no email, no timestamp until the receiver asks for one.
5. **Exit codes:** `0` when the hook answers 2xx; `1` when the post fails (network error or non-2xx), with the reason on stderr; `1` with a usage line on stderr when `<value>` is missing or the command is not `revoke`, and nothing is posted. Why: a script calling the CLI must be able to tell that the hook never heard of the revocation.
6. **The command logic lives in `src/revoke-command.js` (new): it exports `HOOK_URL` (new, the only place the URL is written) and `REVOKE_COMMAND`, and an async `runRevokeCommand(args, { fetchFn, writeError })` (defaults: global `fetch` and stderr) that resolves to the exit code. `src/cli.js` (new) only awaits it with `process.argv.slice(2)` and sets `process.exitCode` to the result.** Why: tests import `src/revoke-command.js` with a stub fetch, so no test sends a request off the machine on every run or fails offline, and no entry-point guard is needed. A try is not proven this way: with `craft.detached = true` in `.git/config` a try's real effect is skipped (`/Users/juan.nunez/code/craft/plugin/references/ask.md:16`, `/Users/juan.nunez/code/craft/plugin/skills/try/SKILL.md:14`). One constant because the user's rule forbids repeating a string.
7. **No new dependencies.** Node's global `fetch` and `node:test` cover it. Why: the repo has none (`package.json` is `{"type":"module"}`).
8. **Tests are required.** Revocation is authentication: tests cover revoke, the not-revoked case, the token staying revoked when the hook answers non-2xx, and the CLI's post, order and exit codes with a stubbed fetch.

## Assumptions

1. **Revocation only needs to hold inside one process; the hook receiver is what makes it durable.** Assumed, still: the code holds it in one process as designed (`src/token.js:5`), and `try/6-cross-process.cli.log` shows a value revoked by the CLI reported not revoked in the next process; whether that is enough is a product call. If wrong, a token revoked from the CLI is still valid for `isTokenRevoked` in every other process (including a server), and revocation needs a shared store (file or database). Confirm: the human.
2. **`https://example.com/hook` accepts a JSON `POST` with `{ "value" }` and answers 2xx.** Assumed, still: the CLI sends exactly that request (`src/revoke-command.js:19`, seen by a local server in `try/1-cli-success.server.log`), but the real hook was never sent it; `example.com` is reserved for examples (RFC 2606 section 3), and no test or try in this work posts to it; the first real post is pending for the human (`detached.md`). If wrong, every CLI run exits `1`. Confirm: the human, or the owner of the real hook.
3. **Node's global `fetch` and `crypto` exist at runtime.** Tested: works at `src/revoke-command.js:10` (default `fetchFn = fetch`, used for real in `try/1-cli-success.cli.log`). Also `node -e "console.log(typeof fetch, typeof crypto.randomUUID)"` printed `function function` on Node v24.20.0 in this repo. If `fetch` is missing, the CLI throws an uncaught `ReferenceError` while evaluating the default `fetchFn = fetch` (`src/revoke-command.js:10`), before revoking, and exits `1` with a stack trace; `crypto` is used only by `createToken` (`src/token.js:3`), not on the CLI path.
4. **The tests run with `node --test`.** Tested: `node --test` runs `test/revoke.test.js` (`test/revoke.test.js:39` onward) with `test/token.test.js` and passes 11 of 11. If wrong, the new tests need another runner.
