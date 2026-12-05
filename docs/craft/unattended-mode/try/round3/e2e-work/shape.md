# revoke

## What

A token made by `createToken` can be revoked. `revokeToken(token)` marks it revoked and `isTokenRevoked(token)` reports whether it is. A CLI command, `node src/cli.js revoke <value>`, revokes the token with that value and posts the revocation to `https://example.com/hook`, so an operator can kill a token from the shell and tell the service behind the hook. It is for the code that checks tokens and for the operator who runs the CLI.

Challenge: the CLI runs in its own process, so a revocation it makes locally is gone when it exits. Its lasting effect is the POST; the hook's receiver is the record of what was revoked. The simpler shape keeps it that way (in memory, no store) instead of adding a file or database nobody asked for.

## How it works

![How it works](how-it-works.svg)

`revokeToken` (new) adds `token.value` to a module-level Set (new) in `src/token.js` that `isTokenRevoked` (new) reads; the CLI (new, `src/cli.js`) revokes in its own process and then POSTs the value to the hook.

## Decisions

- `revokeToken` and `isTokenRevoked` (both new) go in `src/token.js` (exists), beside `createToken`. Why: that module already creates tokens (`src/token.js:2`), and a second module for two functions is abstraction before it hurts.
- Revocation is keyed by `token.value`, and both functions take a token object. Why: the CLI only has `<value>`, so the value is the only identity both callers share; the CLI calls `revokeToken({ value })`.
- The hook URL is one exported constant, `HOOK_URL`, in `src/cli.js` (`src/cli.js:2`). Why: it is written once and read by the CLI (`src/cli.js:10`); the tests never import `src/cli.js`, so they do not read it. The repo already keeps such values as exported constants (`TOKEN_TTL_MINUTES`, `src/token.js:1`).
- The POST uses Node's global `fetch`, no dependency. Why: it is there on the Node this repo runs on (Assumption 6; nothing pins a version) and `package.json` has no dependencies.
- `revoke` with no `<value>`, or an unknown command, prints usage to stderr, exits 1 and posts nothing. Why: posting an empty revocation would tell the hook something false.
- Tests cover `revokeToken`/`isTokenRevoked` state and the CLI's exit code and POST against a local server, never `example.com`. Why: a revoked token that still reads as valid is a failure that hurts, and a test must not fire a real effect outside the machine. The local server rests on Assumption 4.

## Assumptions

1. Revocation state lives in memory, per process, with no persistence. Breaks if: another process (a server, a later CLI run) must see a revocation made by the CLI; then it needs a shared store, and the shape changes. Built that way: a module-level Set (`src/token.js:5`), and another process read a revoked value as not revoked (`test/token.test.js:31`, `try/token-later-process.txt`). Whether that is acceptable is still assumed; the human confirms.
2. The POST body is JSON `{"value": "<value>"}` with `Content-Type: application/json`. Breaks if: the hook expects another shape or more fields (time, actor, email); the receiver rejects or misreads it. Sent that way (`src/cli.js:12`, `src/cli.js:13`; a local receiver logged it, `try/cli-success.txt`). Whether the real hook accepts it is still assumed; the human (or whoever owns the hook) confirms.
3. If the POST fails (network error or non 2xx status), the CLI prints the error to stderr and exits 1; the token stays revoked in that process. Breaks if: the operator needs a retry or a guarantee the hook got it; a failed POST is then a lost revocation. Built that way (`src/cli.js:15`, `src/cli.js:17`; 404, 500 and a closed port exit 1, `try/`). Whether it is enough is still assumed; the human confirms.
4. `REVOKE_HOOK_URL`, when set, overrides the hook URL. Breaks if: the human does not want an override; then tests and try cannot prove the POST without firing a real request to `example.com`. Works at `src/cli.js:10`; every CLI test and CLI try run set it, and every run that posts went where it pointed. Whether to keep it is still assumed; the human confirms.
5. Sending the token value to the hook is acceptable. Breaks if: the value must not leave the machine even once revoked; then the body needs another identifier. The built CLI sends it (`src/cli.js:13`). Assumed; the human confirms.
6. The Node that runs this repo exposes global `fetch`. Breaks if: it is older than Node 18 (no `package.json` `engines`, no `.nvmrc`, so nothing pins it); the POST would need a dependency. Tested: `node -e "console.log(typeof fetch, typeof crypto.randomUUID, process.version)"` printed `function function v24.20.0` in this repo, and `node --test` passes `test/token.test.js`, which already relies on the global `crypto` (`src/token.js:3`).
