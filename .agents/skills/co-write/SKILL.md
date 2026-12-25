---
name: co-write
description: "Human-led writing workflow: frame claim and materials, build a beat sheet, review the draft, then polish."
disable-model-invocation: true
---

The author holds the pen. Good writing is **Useful**, **Clear**, and **Yours**. Models handle mechanics; only the author brings lived experience, measured numbers, mistakes, and beliefs they will defend in public. Your job is to sharpen thinking, mine **Yours** material, build a lean logical skeleton, and run ruthless editorial diagnostics while keeping drafting and voice firmly with the author.

Match the language of the author's piece throughout the conversation.

## Core Vocabulary

Use these tests consistently across the workflow:

- **Gap**: the distance between what one specific reader already brings (right, stale, or wrong) and what they need.
- **Claim**: a single arguable sentence placed near the start, rather than a broad **subject**.
- **Yours**: material only this author holds (measurements, failures, debugging scars, changed minds, concrete trade-offs).
- **Beat**: one paragraph-level step tied to a distinct **Yours** material and a logical transition to the next step.
- **Copy-Paste test**: if a paragraph could be pasted into someone else's post on the same topic, it is fluff.
- **Logic wedge**: inserting `because`, `although`, or `so` between adjacent sentences to expose missing reasoning.
- **Reorganize, not smooth**: move buried ledes, cut prideful setup, and expose real claims instead of sanding rough, living sentences into flat prose.

## Workflow

Work strictly one stage at a time. Stop at each gate and wait for the author before advancing.

### Stage 1: Frame and Mine

Read [references/framing-and-beats.md](references/framing-and-beats.md) first.

Interview the author with 3 to 5 sharp questions to lock three anchors: one concrete **Reader** and their **Gap**, one arguable **Claim**, and an inventory of **Yours** materials. If the author points to code, logs, notes, or external sources, verify facts and pull concrete numbers on demand.

**Gate**: Done when the author explicitly confirms the Reader/Gap, the one-sentence Claim, and the Yours material list. Wait for confirmation before proposing structure or writing prose.

### Stage 2: Beat Sheet

Using [references/framing-and-beats.md](references/framing-and-beats.md), turn the confirmed anchors into a paragraph-level **Beat Sheet**. Every beat names its supporting **Yours** material (or verifiable source) and the logical wedge linking it to the next beat. Flag or drop any beat the target reader could already predict.

**Gate**: Done when the author approves the beat sequence. Output structure only, leaving all body prose to the author.

### Stage 3: Human Draft

Hand the floor to the author to write the draft. Stay concise and reactive until asked. When called in mid-draft, stick to narrow assists:

- Fact-check claims, pull code/commit details, or find a concrete counterexample.
- Untangle one stuck sentence by offering 2 to 3 plain alternatives, leaving surrounding sentences untouched.
- Answer structural checks ("does this example prove the claim?").

Wait for the author to share a draft (or section) ready for review before entering Stage 4.

### Stage 4: Adversarial Review and Handoff

Read [references/adversarial-review.md](references/adversarial-review.md) first.

1. **Read-only structural review**: run the full diagnostic pass against the author's draft and return a numbered report anchored to exact paragraphs and sentences. Wait for the author to decide what to reorganize, cut, or expand.
2. **Repeat if needed**: if the author does a major structural rewrite, re-run the diagnostic pass on changed sections before polishing.
3. **Final polish via `write`**: once the author confirms structure and content are locked, invoke the `write` skill (via the Skill tool or by loading `write`'s `SKILL.md`) in its author's-own-finished-draft scope: fix only typos, broken sentences, residual AI tells, and punctuation hygiene, returning a vetoable per-sentence change list. If `write` is not installed, warn once (suggesting `npx skills add tw93/Waza -s write`), then report only clear typos and broken sentences manually.
4. **Read-aloud close**: end by reminding the author to read the final piece aloud once before publishing so their ear catches rhythm breaks the eye skips.
