# revoke: try

Nothing to build or migrate. Node v24.20.0, run from the repo root. The hook was a throwaway local `node:http` receiver on 127.0.0.1 (in the session scratchpad, not in the repo) that logs each request's method, path, content type and body, and answers 200, 404 or 500. Every CLI run set `REVOKE_HOOK_URL` to a 127.0.0.1 address: the receiver, or for the closed-port run a port with nothing listening. Nothing was sent to `example.com`.

## A revoked token reads revoked
Passed. One `node` process created a token, read it not revoked, called `revokeToken`, then read it revoked. Proof: [try/token-in-process.txt](try/token-in-process.txt)

## A token never revoked reads not revoked after another was revoked
Passed. Same process: after `a` was revoked, `b` read `false`. Proof: [try/token-in-process.txt](try/token-in-process.txt)

## `isTokenRevoked({ value })` matches a token revoked as the created object
Passed. `isTokenRevoked({ value: a.value })` read `true` after `revokeToken(a)`. Proof: [try/token-in-process.txt](try/token-in-process.txt)

## Another process does not see a revocation
Passed. The in-process script printed the revoked token's value on its `VALUE` line (the try script lives only in the session scratchpad, not in the repo, so this provenance lasts only until the scratchpad is cleared), and a later `node` process read that same value as `false`. The reader running alongside the revoker was seen only through the suite's test `another process does not see a revocation`. Proof: [try/token-later-process.txt](try/token-later-process.txt), [try/tests.txt](try/tests.txt)

## `revoke <value>` sends exactly one POST with the JSON body, then exits 0
Passed. The receiver logged one `POST /hook` with `application/json` and body `{"value":"tok-live-1"}`; the CLI exited 0. Proof: [try/cli-success.txt](try/cli-success.txt)

## `revoke` with no value exits 1 and sends no POST
Passed. Usage printed (stderr per `src/cli.js:5`; the capture merges both streams), exit 1, the receiver logged 0 requests. Proof: [try/cli-no-value.txt](try/cli-no-value.txt)

## A 404 or 500 from the hook, or an unreachable hook, exits 1
Passed. 404 and 500: the receiver got the POST, the CLI printed the status and exited 1. Closed local port: `fetch failed` with `ECONNREFUSED`, exit 1. Proof: [try/cli-hook-404.txt](try/cli-hook-404.txt), [try/cli-hook-500.txt](try/cli-hook-500.txt), [try/cli-closed-port.txt](try/cli-closed-port.txt)

## The CLI posts to `https://example.com/hook` when `REVOKE_HOOK_URL` is unset
Skipped: it leaves the machine (a real POST to example.com). Listed as pending in `detached.md`. The fallback was read in the code at review (`src/cli.js:10`).

## The whole suite
Passed. `node --test`: 10 tests, pass 10, fail 0. Proof: [try/tests.txt](try/tests.txt)
