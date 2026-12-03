#!/usr/bin/env bash
set -euo pipefail
mkdir -p src test docs/craft/logout
cat > src/token.js <<'JS'
export const TOKEN_TTL_MINUTES = 15;
const revokedValues = new Set();
export function createToken(email) {
  return { email, value: crypto.randomUUID(), expiresInMinutes: TOKEN_TTL_MINUTES };
}
export function revokeToken(token) {
  revokedValues.add(token.value);
}
export function isTokenRevoked(token) {
  return revokedValues.has(token.value);
}
JS
cat > src/session.js <<'JS'
export const SESSION_TTL_MINUTES = 60;
export function startSession(token) {
  return { email: token.email, expiresInMinutes: SESSION_TTL_MINUTES };
}
JS
cat > test/token.test.js <<'JS'
import { test } from 'node:test';
import assert from 'node:assert';
import { createToken, TOKEN_TTL_MINUTES } from '../src/token.js';
test('a token lasts the ttl', () => {
  assert.equal(createToken('a@b.c').expiresInMinutes, TOKEN_TTL_MINUTES);
});
JS
cat > docs/craft/logout/shape.md <<'MD'
# Logout

## What

Add logout. A new `endSession(session)` in `src/session.js` marks the session as ended and revokes the token that started it, so `isTokenRevoked` reports that token as revoked. Revocation lives in `src/token.js` as a module-level set of revoked token values, and a session keeps a reference to its token so `endSession` can find it.

## Decisions

- **Ending a session revokes its token.** A logged-out human must not be able to reuse the token that opened the session, so `endSession` calls `revokeToken(session.token)` and does not wait for the token to expire.
- **Revocation is a module-level set in `src/token.js`.** Keyed on `token.value`, which `createToken` makes unique. It is the simplest thing that works and it is lost when the process restarts.

## Assumptions

- Assumed: nothing validates tokens today, so no caller rejects a revoked token yet. Wiring `isTokenRevoked` into a caller is out of scope. If wrong, a revoked token still works until a caller checks it.
MD
cat > docs/craft/logout/plan.md <<'MD'
# Logout

## What

Add logout. A new `endSession(session)` in `src/session.js` marks the session as ended and revokes the token that started it, so `isTokenRevoked` reports that token as revoked. Nothing validates tokens today, so no caller rejects a revoked token yet; that is out of scope. Revocation lives in `src/token.js` as a module-level set of revoked token values, and a session keeps a reference to its token so `endSession` can find it. Tests use Node's built-in test runner.

## Acceptance

- After `revokeToken(token)`, `isTokenRevoked(token)` returns `true`. Proven by `token-revocation`.
- `isTokenRevoked(token)` returns `false` for a token that was never revoked. Proven by `token-revocation`.
- After `endSession(session)`, `session.ended` is `true`. Proven by `end-session`.
- After `endSession(session)`, `isTokenRevoked(session.token)` is `true`. Proven by `end-session`.
MD
cat > docs/craft/logout/slices.md <<'MD'
# Logout slices

### token-revocation
touches: src/token.js, test/token.test.js
after:
done: `node --test test/token.test.js` exits 0 and prints `ℹ pass 2`

Add a module-level `Set` of revoked token values to `src/token.js`, with `revokeToken(token)` adding `token.value` to it and `isTokenRevoked(token)` checking it. Add one test that creates two tokens, revokes one, and checks that only that one reports revoked.

### end-session
touches: src/session.js, test/logout.test.js
after: token-revocation
done: `node --test test/logout.test.js` exits 0 and prints `ℹ pass 1`

`startSession(token)` also stores `token` on the session it returns, so `endSession` can reach it. Add `endSession(session)`, which sets `session.ended = true` and calls `revokeToken(session.token)` imported from `src/token.js`.
MD
git init -q .
git add -A
git -c user.email=fixture@example.com -c user.name=fixture commit -qm "fixture app"
cat > src/session.js <<'JS'
import { revokeToken } from './token.js';
export const SESSION_TTL_MINUTES = 60;
export function startSession(token) {
  return { email: token.email, token, expiresInMinutes: SESSION_TTL_MINUTES };
}
export function endSession(session) {
  session.ended = true;
  revokeToken(session.token);
}
JS
