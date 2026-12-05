# revoke: try

To run it: nothing to build or migrate. Node v24.20.0, every command run from the repo root. The CLI ran with real `fetch`, but `--import ./docs/craft/revoke/try/redirect-fetch.mjs` rewrote the destination from `HOOK_URL` to `LOCAL_HOOK` on `127.0.0.1`, so nothing left this machine. The local hook is `try/hook-server.mjs <status>`, which logs each request and answers with that status. Each capture starts with the exact command that produced the output under it; for CLI and script runs the capture wrapper merged stderr into stdout and appended `exit=<status>`.

## Token API: passed

`try/token-api.mjs` imports `src/token.js` in a fresh process. Before: `false`. After `revokeToken(a)`: `true` for `a`, `true` for `{ value: a.value }` alone, `false` for another token. Proof: [5-token-api.log](try/5-token-api.log), script [token-api.mjs](try/token-api.mjs).

## CLI revokes and posts to the hook: passed

`node src/cli.js revoke tok-live-123` with the hook answering 200. The redirect logged `intercepted https://example.com/hook`, so the CLI targets `HOOK_URL`. The server received `POST /hook`, `Content-Type: application/json`, body `{"value":"tok-live-123"}`. Exit `0`. Proof: [1-cli-success.cli.log](try/1-cli-success.cli.log), [1-cli-success.server.log](try/1-cli-success.server.log).

## CLI when the hook answers 500: passed

A second run, `revoke tok-live-456`, with the server started as `hook-server.mjs 500`. The server received the same kind of request with body `{"value":"tok-live-456"}`; the CLI printed `hook answered 500` on stderr and exited `1`. Proof: [2-cli-hook-500.cli.log](try/2-cli-hook-500.cli.log), [2-cli-hook-500.server.log](try/2-cli-hook-500.server.log).

## CLI when the hook is unreachable: passed

`try/free-port.mjs` took a free port and released it, so nothing listens there; the CLI was pointed at it. It printed `fetch failed` and exited `1`. Seen: the message does not name the cause, because the command writes only `error.message` (`src/revoke-command.js:28`); a separate `fetch` to a released port gave message `fetch failed` with cause `ECONNREFUSED`, which the operator never sees. Proof: [3-cli-network-error.cli.log](try/3-cli-network-error.cli.log), [7-fetch-cause.log](try/7-fetch-cause.log).

## CLI usage errors: passed

No arguments, `other x`, and `revoke` with no value: each printed the usage line and exited `1`. No `intercepted` line appeared, so `fetch` was never called. Proof: [4-cli-usage.cli.log](try/4-cli-usage.cli.log).

## Revocation does not outlive the process: seen, as designed

`node src/cli.js revoke tok-live-999` exited `0` and the hook received the post; a second process, `try/check-revoked.mjs tok-live-999`, then printed `revoked in this process false`. The `Set` dies with the CLI process, exactly as Decision 2 and Assumption 1 of `shape.md` say. Whether that is enough is for the human. Proof: [6-cross-process.cli.log](try/6-cross-process.cli.log), [6-cross-process.server.log](try/6-cross-process.server.log).

## Real post to https://example.com/hook: skipped

Skipped because it leaves the machine (a request to someone else's service) and `craft.detached = true`. Listed as pending in `detached.md`. This is Assumption 2 of `shape.md`: whether the hook accepts the request is only known once the human runs it.
