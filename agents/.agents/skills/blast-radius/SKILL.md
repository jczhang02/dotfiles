---
name: blast-radius
description: Find what a change breaks outside its diff, and prove the one fact its safety rests on by running real code. Use for "blast radius", "what could this break", or a small diff you don't trust before it ships.
---

# Blast radius

Find what a change breaks somewhere else, before it ships. Listing the callers is not the job; grep does that in a second. The job is the breakage grep won't show you.

## Proof levels

A writeup that sounds right reads as convincing whether or not it is true. So find the one or two facts the change's safety rests on and push each as far down this list as is cheap, saying where it stopped:

1. Claimed. Worthless on its own.
2. Pointed at: a real `file:line`, or the library's own source.
3. Walked: you traced the failure step by step and it does not reach.
4. Ran: a script or test that calls the real code and fails loud if you are wrong.
5. Reproduced in the running program.

Level 4 is usually one small script that imports the same library version the program ships and calls the exact function you are worried about.

## Steps

1. Read the change: the diff, the symbols it adds, changes and deletes, and what it now does differently, including the part the diff doesn't spell out. Pull the PR and its commits when there is one.
2. Find the **safety fact**: most risky-looking changes are safe because of a single fact, like "this call only drops cache entries that are already dead". If it holds, most risky cases clear at once. Spend your time here, not on a long list of maybes.
3. Look where grep stops. Read the source of the library you call, at its pinned version, with any local patch. Work out when things run: async scheduling, teardown, framework lifecycle. Follow what a symbol search misses: JSON a command or API emits, a database column, a wire format, another language or a document reading the same bytes, a feature flag, code three hops downstream.
4. Rate each risk with a real chance of happening and a real cost if it does. Keep the confirmed risks; list the checked-and-cleared ones separately. Cite a real `file:line`; a search that finds nothing is still an answer.
5. Prove the safety fact: write a script or test that runs the real code, run it, and paste what happened.
6. For a wide change, tell the user that `/interrogate` would put the change in front of models from other vendors.

## Report

- **What it does.** What changed, including the part that isn't obvious.
- **The safety fact.** State it, its proof level, and the proof. Unproven facts are marked unproven.
- **Risks.** Each names how it breaks, the `file:line`, how likely and how bad, and how to check. Paste the proof for the ones that matter.
- **Cleared.** What you checked and why it holds.
- **Before you merge.** The cheapest test or repro that catches the real bug, including the script you wrote.

Strip anything private before the report goes anywhere public.
