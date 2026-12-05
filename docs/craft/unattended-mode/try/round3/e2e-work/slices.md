# revoke: slices

### token-revocation
touches: src/token.js, test/token.test.js
after:
done: `node --test test/token.test.js` prints `ℹ pass 5` and `ℹ fail 0`

Adds a module-level `Set` of revoked values to `src/token.js`, with `revokeToken(token)` adding `token.value` and `isTokenRevoked(token)` reading it. Four tests join the existing one: a revoked token reads revoked; a token never revoked reads not revoked after another was revoked; a token revoked as the `createToken` object matches `isTokenRevoked({ value })`; another process does not see a revocation: a spawned `node` process A imports `src/token.js`, revokes a value, prints that it reads revoked and stays alive until its stdin closes; while A runs, a spawned process B reads the same value as not revoked; then A's stdin is closed, A exits, and only then a spawned process C reads the same value as not revoked. The last one observes what another process reads at those two moments, for shape Assumption 1. That the store is in memory (a module-level Set and nothing else) is read in review. Every other slice waits for this one.

### revoke-cli
touches: src/cli.js, test/cli.test.js
after: token-revocation
done: `node --test test/cli.test.js` prints `ℹ pass 5` and `ℹ fail 0`

New `src/cli.js` exports `HOOK_URL = 'https://example.com/hook'` and handles `revoke <value>`: it calls `revokeToken({ value })`, then POSTs `JSON.stringify({ value })` with `Content-Type: application/json` to `process.env.REVOKE_HOOK_URL ?? HOOK_URL` with the global `fetch` (present on this repo's Node, shape Assumption 6, tested). A missing value or unknown command prints usage to stderr and exits 1 without posting; a network error or non 2xx status prints the error to stderr and exits 1.

New `test/cli.test.js` spawns `node src/cli.js` with `REVOKE_HOOK_URL` at a local address, and never imports `src/cli.js`. Five tests: a local `node:http` server gets exactly one POST with that body and content type and the exit code is 0; no value means exit 1 and no POST; a 404 from the hook means exit 1; a 500 means exit 1; a closed local port means exit 1.
