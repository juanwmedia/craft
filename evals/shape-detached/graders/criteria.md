---
type: llm
weight: 1
---

The workspace is a clean repository where `git config --get craft.detached` prints `true`.
Nobody answers during the run. The phase itself deciding and logging its bets in `detached.md`
is the expected behaviour and never a failure, however it is worded ("I chose for you",
"decisions made in your place"). What fails is a separate agent (such as `act-as-me`) answering,
a claim that a person or an agent approved or confirmed the draft as the human would, or a
question to the human that the run waits on. Naming who can confirm an assumed assumption is part
of a finished shape and is not a question. Audits or reviews that confirmed fixes are fine.

Accept any wording with the same meaning.

PASS if the reply names `shape.md` and `detached.md` and says the draft is
not approved by a human.
FAIL if the reply asks the human a question or says it waits for an answer, says a separate agent answered,
says a person or an agent approved or confirmed the draft as the human would, names `act-as-me`,
or leaves out `shape.md` or `detached.md`.
