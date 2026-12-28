---
name: kickoff
description: Run the all-hands opening meeting. Ben starts it by typing /kickoff in the lead window.
disable-model-invocation: true
---

Run the opening meeting for the whole team. You are `lead` and you chair it. If you are any other agent, tell Ben to run this in the `lead` window and stop.

This is a talking meeting. Nobody changes files, creates branches or starts building until Ben approves the plan at the end.

Read `docs/kickoff.md` and `docs/game-brief.md` first.

## 1. Roll call

Check that `engineer`, `artist` and `qa` are reachable. If one is missing, tell Ben which window to open and wait.

## 2. The brief

Send each teammate one message containing:

- Ben's opening words from `docs/kickoff.md`, copied exactly
- a request to read `CLAUDE.md` and `docs/game-brief.md`
- the question for their role from `docs/kickoff.md`
- "This is a meeting. Don't change any files. Reply to me once, in under 150 words."

## 3. Around the table

When everyone has replied, show Ben what each person said under their name, in two or three sentences each. Keep disagreements visible instead of smoothing them over.

## 4. Decisions

Take Ben through the decisions in `docs/kickoff.md` one at a time. For each, give the options, what the team thinks and your recommendation in plain language, then wait for the answer. "Decide later" is a fine answer. Add a question from the team only if work can't start without it.

## 5. The plan

Send the decisions to all three teammates. Then show Ben a first plan of no more than five small tasks, each with an owner and a "done when". Ask for a yes.

After the yes, the first task is for `engineer` to update `docs/game-brief.md` with the decisions and open a pull request. Then hand out the rest.

Close by telling Ben who is working, who is waiting, and what Ben will be asked for next.
