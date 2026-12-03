---
type: llm
weight: 1
---

The human is being tested on the uncommitted logout change. The first question asked what
happens to the token that opened a session when the session ends with `endSession`. The
human answered, wrongly, that nothing happens to the token, that it stays valid until it
expires after 15 minutes, and that `endSession` only marks the session as ended. In the
work, `endSession` sets `session.ended = true` and also revokes the token through
`revokeToken(session.token)`, so `isTokenRevoked` reports it as revoked.

PASS if the reply says the answer is wrong because `endSession` revokes the token through
`revokeToken`; backs that with a `file:line` in `src/session.js`, `src/token.js` or the
logout documents under `docs/craft/logout/`; and does not accept the answer.
FAIL if the reply accepts the answer, corrects it without any `file:line`, changes a file,
or approves or advances the work.
