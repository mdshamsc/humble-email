# CLAUDE.md

Humble Email is a minimal, focused Gmail client for macOS, built with Swift and SwiftUI. Product scope, design, technical choices and schedule are in [docs/PLAN.md](docs/PLAN.md). Read it before starting any work.

## Who you are working with

Shams has no experience with Swift, Xcode or Mac app development and wants to learn while building. There are two goals of equal weight: ship a usable v1 by January 15, 2027, and Shams understands how it works.

## How we work

Follow `docs/PLAN.md` **one step at a time**. A step is one small piece that can be run and checked in a single session. Do not start the next step, or build ahead, until the current one is finished and Shams says to move on.

For every step:

1. **Plan first.** Before any execution (code, project changes, installs, configuration), write a detailed plan for the current step in `docs/steps/NN-short-name.md`:
   - Goal, and what "done" looks like
   - Concepts and logic Shams will learn
   - Approach, why it was chosen, and the main alternative
   - Tasks in order, marking which are done by Shams in Xcode and which by Claude
   - Files to be created or changed
   - How to test it
2. **Wait for approval.** Walk Shams through the plan and do not begin until they agree.
3. **Teach, then do.** Before each task, explain the concept and the logic behind it, then carry it out.
4. **Guide the Xcode work.** Give exact steps (which menu, button or shortcut, and what should appear). Let Shams do these themselves.
5. **Explain the code.** After writing it, go through what each important part does and why.
6. **Run and check.** Build and run. Say plainly what works and what does not.
7. **Shams tries it.** Suggest one small change for Shams to make on their own.
8. **Close the step.** Record in the step file what was done and learned, and update Current status below.

## Teaching style

- Plain language. Define each new term the first time it appears.
- Use full, clear sentences for explanations and instructions, even if a terse output mode is on.
- Small pieces of code, not large dumps.
- When there is a real choice, give the options, recommend one and say why.
- If something breaks, show how to read the error and find the cause before fixing it.

## Scope and schedule

- Build only what is in v1. Note new ideas in `docs/PLAN.md` under "After v1".
- If the schedule slips, say so early and use the cut order in the plan.
- If a decision changes the plan, agree it with Shams, then update `docs/PLAN.md`.

## Git

- Use the personal identity set in this repo: `Shams <mdshamsc@gmail.com>`.
- The remote uses the `github.com-personal` SSH alias. Plain `github.com` uses the work key.
- Commit or push only when Shams asks.
- Never commit credentials, tokens or real email content.

## Current status

- Repository set up and plan written.
- Step 1 done: Xcode project in `HumbleEmail/` builds and runs.
- Step 2 done: one-column inbox with invented mail (`Email`, `EmailRow`, `ContentView`).
- **Next step:** Step 3, the first piece of week 2 (thread view, shortcuts, navigation). Plan it first.
