# The Factory

How this project is built. Read this to operate the system, audit it, or pick it up cold.

`CLAUDE.md` is the law — what must be true. This file is the mechanism — how
the law is executed and verified. Where the two disagree, `CLAUDE.md` wins and
this file is the bug.

## The one-paragraph version

Built by a loop of four roles working from disk, not from memory. A **scholar**
reads sources and writes evidence. A **teacher** turns evidence into one spec.
A **student** implements exactly one approved spec. The **user** holds every
creative and one-way-door decision. Each pass writes its result to disk before
it ends, so the next pass resumes from files alone.

## The records

| Record | Answers | Written by |
|---|---|---|
| `DOCS/THESIS.md` | What are we building and why | teacher, from user direction |
| `DOCS/DECISIONS.md` | Who decided what, when, at what confidence | any role; **only the user** promotes to `agreed` |
| `DOCS/READINGS.md` | What evidence a claim rests on | scholar |
| `openspec/changes/*/` | What exactly gets built | teacher |
| `tasks/state.json` | Where the build stands right now | every pass |
| `tasks/session.log` | What happened, in order | every pass |

### The trace

Any line of code answers "why do you exist?" by walking backwards:

```
line of code
  → the task in openspec/changes/<change>/tasks.md that required it
  → the requirement in that change's spec/
  → the proposal that framed it
  → the DECISIONS.md entry the proposal cites
  → the READINGS.md entry that decision rests on
  → the source itself
```

## The roles

**Scholar** — reads literature and reference tools, writes READINGS.md entries.
No opinions without a source.

**Teacher** — brainstorm → converge → write ONE spec. Zero implementation code.
Every non-obvious claim cites a READINGS entry.

**Student** — implements exactly one approved spec. If the spec is ambiguous,
stop and flag it. Never improvise around a spec.

**User** — holds product shape, GUI, pricing, brand, legal, every one-way door.
Promotes decisions to `agreed`. Runs the live visual review.

## Gates

A gate is a script that exits non-zero, not a sentence that says "done".

- **A gate that only passes because a sentence exists is a defective gate.**
- **Gates print what they did *not* prove.**
- **No visual gate is ever self-certified.**

## Standing bars

- **Surgical minimalism**: every line justified or absent. No placeholders, no
  "temporary" code.
- **Determinism**: meaning comes from specification. The LLM proposes; the spec
  disposes.
- **Cost-per-km**: spend is fuel, progress is distance. Lower cost per km, never
  burn faster.
