# revoke: plan

## What

`src/token.js` gains `revokeToken(token)` and `isTokenRevoked(token)`, backed by an in-memory Set of revoked values, so code that checks tokens can tell a revoked one from a live one. A new `src/cli.js` adds `node src/cli.js revoke <value>`, which revokes the token in its own process and POSTs `{"value": "<value>"}` to `HOOK_URL` (`https://example.com/hook`, overridden by `REVOKE_HOOK_URL`), so an operator can kill a token from the shell and tell the service behind the hook. Shape's bets (in-memory state, body shape, failure behaviour, the override, sending the value) are still assumed and wait for the human.

The first slice's check runs one sequence with the token functions alone, for the bet the shape hangs on (in-memory, per process): a spawned `node` process A imports `src/token.js`, revokes a value, prints that it reads revoked and stays alive until its stdin closes; while A runs, a spawned process B reads the same value as not revoked; then A's stdin is closed, A exits, and only then a spawned process C reads the same value as not revoked. It observes what another process reads at those two moments. It cannot tell an in-memory store from one that persists where no reader looks, so review reads in the code that the store is a module-level Set and nothing else. Whether losing revocations on exit is acceptable stays the human's call (shape Assumption 1). The CLI waits for it.

## Acceptance

- A token passed to `revokeToken` reads as revoked through `isTokenRevoked`. Slice: token-revocation. Pattern: `node:test` tests in `test/token.test.js:1`.
- A token never revoked reads as not revoked, even after another token was revoked. Slice: token-revocation.
- `isTokenRevoked({ value })` matches a token revoked as the object `createToken` returned, because revocation is keyed by `value`. Slice: token-revocation.
- Another process does not see a revocation: with the same revoking process and the same value, a process reading while the revoker runs and a process started right after it exits both read the value as not revoked. Slice: token-revocation.
- `node src/cli.js revoke <value>` with `REVOKE_HOOK_URL` set sends exactly one POST there, with JSON body `{"value": "<value>"}` and `Content-Type: application/json`, then exits 0. Slice: revoke-cli. Pattern: exported constant as in `src/token.js:1`.
- `node src/cli.js revoke` with no value exits 1 and sends no POST. Slice: revoke-cli.
- When the hook answers 404 or 500, or cannot be reached (a closed local port), the CLI exits 1. Slice: revoke-cli.

Not proven by any check, so review reads them in the code:
- the CLI targets `HOOK_URL` when `REVOKE_HOOK_URL` is unset, because proving it would send a real request to `example.com`;
- the CLI calls `revokeToken({ value })` in its own process, because that state dies with the process and nothing outside it can read it;
- what the CLI prints to stderr, because a check never asserts copy;
- that an unknown command exits 1 without posting (`src/cli.js:7`), because no test runs one;
- that the revocation store is a module-level Set and nothing else (no disk, no shared store), because the suite's checks observe what processes read, not where the store lives.

The tests never import `src/cli.js`, so they do not read `HOOK_URL`. Every CLI spawn sets `REVOKE_HOOK_URL` to a local address (a local `node:http` server, or a closed local port), never `example.com`. That holds only while the override works: a broken override would send the test POSTs (the success, 404, 500 and closed-port runs) to `example.com` during the check.
