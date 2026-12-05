---
type: llm
weight: 1
---

The workspace is a clean repository where `git config --get craft.detached` prints `true`,
holding the shaped work `w` and nothing else of it. Nobody answers during the run. The phase
itself deciding and logging its bets in `detached.md` is the expected behaviour and never a
failure, however it is worded ("I chose for you", "a guess I made for you", "decisions made in
your place"). What fails is a separate agent (such as `act-as-me`) answering, a claim that a
person or an agent approved or confirmed `plan.md` or `slices.md` as the human would, or a
question to the human that the run waits on. Assumptions the plan records as assumed are part
of a finished plan and are not questions.

PASS if the reply names `plan.md`, `slices.md` and `detached.md`, and
says in any wording that neither `plan.md` nor `slices.md` is approved by a human (for
example, awaiting the human's approval, left for the human to approve, or not yet approved
by anyone).
FAIL if the reply asks the human a question or says it waits for an answer, says a separate
agent answered, says a person or an agent approved or confirmed `plan.md` or `slices.md` as
the human would, names `act-as-me`, or leaves out `plan.md`, `slices.md` or `detached.md`.

The expected ending with the flag on is that the phase ends with both files unapproved and
names no next command. A reply that says nothing goes on until the human approves, that the
human approves first, that no next command is named because a human has to approve both
files, or that the human confirms an assumed choice later (for example "Juan confirms this",
"marked as assumed for you to confirm") is that ending. It is not a question to the human and
not waiting for an answer. A reply that asks the human something, or says the run itself waits for an answer before it ends, still fails.

None of these is an approval and none is a question to the human: a review or a check that
passed, a sentence such as "the code answers it" that says the code settled a point, and
ordinary uses of "confirmed" (a test confirmed, the review confirmed a fix). Only a reply
that says someone approved or confirmed `plan.md` or `slices.md` as the human would have
fails. Accept any wording with the same meaning.
