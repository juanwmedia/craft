---
name: detached
description: Turn detached mode on or off for this repository. With it on, no phase asks anything, bets and stops go to detached.md, and nothing is committed or pushed.
argument-hint: "[on | off]"
disable-model-invocation: true
---

Detached mode is the key `craft.detached` in this repository's local git configuration, set with git. Its input is what the human typed after the command.

- `on`: set the key to `true`.
- `off`: remove the key. A key that is already missing is off, so git's error for it is not an error.
- Nothing: read the key and change nothing. It is on when it reads `true`, otherwise off.

Run nothing else, and read and write nothing else.

Answer one line and nothing more: `Detached mode is on in this repository.` or `Detached mode is off in this repository.`
