---
name: scientific-method
description: Run experiments one controlled change at a time. Use when planning, launching or changing runs whose results get compared (training, tuning, ablations, benchmarks, evals), when attributing a result to a cause, or when the user asks about or remarks on an experiment in progress.
---

# Scientific method

Every run answers one question, and its result counts only against a **control**: a run identical except for one named change.

## Reading the user's message

Classify each message before you act on it:

- **Order**: it names a change to make ("raise the learning rate to 1e-3"). Make that change.
- **Question or observation**: "why did the loss plateau?", "seed 3 looks odd". Answer it. When a change would help, write it as a **proposal** and stop.
- **Note**: "record this", "later", "worth trying". Record it in the user's words and start no work.

A proposal states the change, the observation behind it, and the expected effect.
It becomes an order only when the user approves that proposal.

## Frozen set

Before the first run, write the **frozen set** into the experiment log: every condition that affects the compared numbers (data, model config, optimizer settings, metric, seeds, code version).
Each run changes one item of the frozen set, named before launch; every other item stays as written.
An idea for a second change becomes a proposal and waits for its own run.

## Before each run

1. State the hypothesis and the observation it rests on (a log line, a metric, a plot).
2. Write which result would support it and which would refute it.
3. Diff the run's config against its control.
   The diff holds exactly the planned change; anything more, stop and report it.

## After each run

1. Append to the experiment log: hypothesis, the one change, result, verdict (supported, refuted, inconclusive).
2. Report the result together with the config diff.
3. Attribute a result to a cause only through a single-factor control.
   When the runs cannot separate two causes, say so and name the control that would.
