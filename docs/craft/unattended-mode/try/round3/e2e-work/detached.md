# Detached log: revoke

Phase: shape
Open: where revocation state lives
Bet: in memory, per process, no persistence
Why: the simplest shape that holds; the hook is the lasting record of a CLI revocation

Phase: shape
Open: POST body shape
Bet: JSON {"value": "<value>"}
Why: nothing specifies it and the value is the only thing the CLI has

Phase: shape
Open: what happens when the POST fails
Bet: stderr and exit 1; the token stays revoked in that process
Why: the operator must see the hook did not get it, and undoing a revocation is the riskier choice

Phase: shape
Open: how tests and try prove the POST without a real request
Bet: REVOKE_HOOK_URL overrides the hook URL
Why: a local server can then receive the POST; firing at example.com is a real effect outside the machine

Phase: shape
Open: whether the token value may be sent to the hook
Bet: yes
Why: a revoked token is dead, and the receiver needs to know which one

Phase: shape
Open: approval of shape.md
Pending: shape.md is a draft not approved by a human
Why: the detached flag is on, so nobody approves in the human's place

Phase: plan
Open: slice.md requires the first slice to prove the still-assumed shape Assumption 1 (in memory, per process, no persistence), and no check can. Review passes 7 and 8 refuted the same three sentences (plan.md:7 opening, slices.md:8 last sentence, plan.md:23) for the same reason: each claims more than the A/B/C cross-process sequence observes. Pass 8 evidence: a deferred shared store passes the sequence and is read as revoked 2s later; a pid-keyed disk store passes and is told apart only by `node --permission`.
Stop: plan review not clean; same findings twice in a row is a wall, so no ninth pass
Why: a bet that in-memory state is acceptable cannot be proven by a test; the human either confirms Assumption 1 or accepts the first slice's check as an observation plus a code read, and the three sentences get narrowed to match

Phase: plan
Open: approval of plan.md and slices.md
Pending: plan.md and slices.md are drafts not approved by a human, and their review is not clean
Why: the detached flag is on, so nobody approves in the human's place

Phase: try
Open: a real POST from `node src/cli.js revoke <value>` to https://example.com/hook with REVOKE_HOOK_URL unset
Pending: skipped, never run; the human runs it or confirms the hook owner accepts the body
Why: it leaves the machine (a request to someone else's service), so with the flag on it is not tried

Phase: close
Open: committing, pushing and opening a pull request for the revoke work
Pending: create a branch named revoke from main; commit only src/token.js, src/cli.js, test/token.test.js, test/cli.test.js and the docs/craft/revoke folder (shape.md, how-it-works.svg, plan.md, slices.md, try.md, the try folder, detached.md) with the message "Add token revocation and a revoke CLI that posts to the hook", whose body says that revokeToken and isTokenRevoked keep revoked values in an in-memory set and that node src/cli.js revoke <value> revokes the token and posts {"value"} as JSON to the hook (REVOKE_HOOK_URL overrides it); push the branch to origin; open a pull request into main, since the branch has none
Why: the detached flag is on and the owner's rules forbid any commit or push without their confirmation

Phase: close
Open: lessons for CLAUDE.md
Pending: none to write; no assumption broke and no slice was added while building, and the repo has no CLAUDE.md or AGENTS.md
Why: a lesson comes only from a broken assumption or a slice added while building

Phase: close
Open: the plan Stop above, after close
Pending: close narrowed the three sentences the plan wall named (plan.md:7, slices.md:8, and the store line now at plan.md:24 after close inserted the unknown-command line) to say only what the cross-process sequence observes, and the close audit passed them; the human still decides whether that observation plus a code read satisfies slice.md's first-slice rule while shape Assumption 1 stays assumed
Why: the plan block cites plan.md:23 and says the sentences still need narrowing, which close has since done
