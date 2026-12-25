# Stage 1 and 2 Reference: Framing, Mining, and Beat Sheets

Loaded during Stage 1 (Frame and Mine) and Stage 2 (Beat Sheet).

## Stage 1: Interview Checklist

Ask 3 to 5 targeted questions in one round. Skip anything the author's initial notes already answered concretely.

1. **One specific reader**: Who is the single person you can picture reading this (role, stage, context)? Reject "developers" or "everyone"; narrow until explanation choices become obvious.
2. **The Gap**: What does that reader already believe (correct, outdated, or mistaken) when they sit down, and what must change in their head by the end?
3. **Subject to Claim**: Draft a one-sentence **Claim** someone informed could reasonably disagree with, and ask the author to sharpen or replace it.
   - Subject (weak): "How we use AI agents for testing."
   - Claim (arguable): "Agent-written unit tests hurt velocity until you ban mocks for external boundaries."
4. **Mine the Yours inventory**: Ask specifically for what only this author witnessed:
   - Measured numbers (latency, cost, time saved, failure rate)
   - Concrete failures, bugs, or dead ends
   - Moments their own mind changed
   - Trade-offs or doubts they still hold
   - The best counterargument they expect from a smart peer

If the author has a topic but thin **Yours** material, say so directly: that is a content problem, not a writing problem. Offer to research, inspect the repo/logs together, or shrink the scope to what the evidence actually supports.

### Stage 1 Output Shape

Present a compact summary for confirmation:

- **Reader**: one concrete persona
- **Gap**: starts believing X -> leaves knowing/doing Y
- **Claim**: one arguable sentence
- **Yours inventory**: bulleted list of concrete facts, stories, numbers, and stances supplied by the author
- **Open questions** (if any): at most 3

Stop and wait for confirmation.

## Stage 2: Beat Sheet Rules

Build a paragraph-level sequence where each beat earns the next. Headings are optional navigation aids; if removing headings breaks the flow, the structure is a list rather than an essay.

For each beat, list only:

1. **Beat purpose** (one line: what this paragraph/section proves or sets up)
2. **Material anchor** (which concrete **Yours** item or verified source carries it)
3. **Link to next beat** (the explicit logical transition: `because`, `although`, `so`, `but`, or the question it raises)

### Structural Checks Before Presenting the Beat Sheet

- **Opening beat**: starts with a startling fact, concrete scene, number, provocative claim, or sharp question. Cut textbook definitions and "in this post I will..." throat-clearing.
- **Material Gate**: every beat carries a distinct, non-predictable material. A category label is not material, a restated point is not a second material, and consensus advice the target reader already expects gets cut or collapsed into one bridge sentence.
- **Closing beat**: stops when the thought finishes, returning to a concrete point from the piece and stating what remains true or unresolved. Cut laundry-list recaps and corny optimism.

Present the beat sheet and stop for author edits or approval.
