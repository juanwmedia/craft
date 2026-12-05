# revoke: plan

## What

`src/token.js` gains `revokeToken(token)` and `isTokenRevoked(token)`, backed by a module-level `Set` of revoked values. A new `src/revoke-command.js` holds `HOOK_URL` and `runRevokeCommand(args, { fetchFn, writeError })`, which revokes the value and posts `{ "value" }` to the hook, resolving to the exit code. A new `src/cli.js` is the thin entry that awaits it and sets `process.exitCode`. One new test file proves all of it with stub fetches, so nothing leaves the machine; the CLI itself is run end to end with global `fetch` stubbed. Why and the bets: `shape.md`.

## Acceptance

1. After `revokeToken(token)`, `isTokenRevoked(token)` is `true`. Slice: revoke-path.
2. `isTokenRevoked` is `false` for a token never revoked. Slice: revoke-path.
3. Revocation keys on `value`: after `revokeToken(createToken(email))`, `isTokenRevoked({ value })` with the same value is `true`. Slice: revoke-path.
4. `runRevokeCommand(['revoke', value])` with a fetch answering 2xx calls it once with `HOOK_URL`, method `POST`, header `Content-Type: application/json` and body `{"value":"<value>"}`, and resolves to `0`. Slice: revoke-path.
5. The value is already revoked when fetch is called (the stub fetch calls `isTokenRevoked` itself). Slice: revoke-path.
6. A non-2xx answer resolves to `1`, writes the reason through `writeError`, and the value stays revoked. Slice: revoke-path.
7. A fetch that rejects (network error) resolves to `1` and writes the reason through `writeError`. Slice: revoke-path.
8. A missing value or a command other than `revoke` resolves to `1`, writes a usage line through `writeError`, and never calls fetch. Slice: revoke-path.
9. End to end: `node src/cli.js revoke <value>`, with global `fetch` replaced by a recording stub through `node --import`, posts `{"value":"<value>"}` to `HOOK_URL` and exits `0`. Slice: revoke-path.
10. `node src/cli.js` with no arguments, under the same stub, exits `1`, writes to stderr, and the stub records no call. Slice: revoke-path.
11. The existing TTL test still passes (a regression guard: it passes today too). Slice: revoke-path. Pattern: `test/token.test.js:4`.
