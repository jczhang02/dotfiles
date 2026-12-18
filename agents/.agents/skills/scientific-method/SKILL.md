---
name: scientific-method
description: Run experiments one controlled change at a time. Use when planning, launching or changing runs whose results get compared (training, tuning, ablations, benchmarks, evals), when attributing a result to a cause, when reporting a measured number, or when the user asks about or remarks on an experiment in progress.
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

The measurement itself joins the frozen set only after two checks:

1. It separates the target case from an easy case that should score differently.
2. It prints an error count and a count of the work done (samples evaluated, requests served).

Then measure the **noise floor**: the spread of the control across repeated runs (seeds for training, at least 5 interleaved runs for timings).

## Before each run

1. State the hypothesis and the observation it rests on (a log line, a metric, a plot).
2. Write the sentence you expect to report ("val loss 3% lower at epoch 50"), the result that would support it, and the result that would refute it.
3. Diff the run's config against its control.
   The diff holds exactly the planned change; anything more, stop and report it.

## After each run

1. Check the number (next section).
2. Append to the experiment log: hypothesis, the one change, result, verdict (supported, refuted, inconclusive).
3. Report the result with the config diff, the run count, the range, and for a timing its limiter: "p50 41 ms to 33 ms, median of 7 runs per side, range 32 to 35 ms, bound by JSON parsing on one core".
4. Attribute a result to a cause only through a single-factor control.
   When the runs cannot separate two causes, say so and name the control that would.

## Checking a number

Answer each check from a run. A difference inside the noise floor is no difference.

- **Fair**: both sides ran as they would be used, with the same tuning effort (search budget, release build, warm-up, data). A side on defaults compares configurations, not methods.
- **Errors**: failures, NaNs and skipped samples are counted, and outputs are correct, not just present.
- **Happened**: the work ran inside the measured region (data loaded, lazy code evaluated, result used).

A timing also needs:

- **Limiter**: why not double? Name the resource or code path that bounds the result, from a profile (py-spy, perf, GPU utilisation) taken in a run you do not report.
- **Limits**: do the arithmetic. Removing a part that takes 10% of the time makes the whole at most about 11% faster; a result past a limit measured something else.
- **Share**: report a component's gain as its share of the end-to-end run.

The verdict is inconclusive when a side ran unfair, errors or work done went unchecked, or a timing has no named limiter.
