# Profile schema (`profile.md`)

`profile.md` is the source of truth. It is plain Markdown the person owns and can edit by hand. Every other output is rendered from it.

## Writing rules

- Write every rule as a **first-person instruction to the assistant**: "Give me hints before answers", not "User prefers hints".
- Follow each rule with a short *Why* note in italics that points to the evidence (one line; see [evidence-notes.md](evidence-notes.md)). Comfort preferences say *Why: my preference* instead.
- Plain language. No style labels ("visual learner" and the like), no diagnoses, no personal details beyond subject names and goals.
- Leave a section in place with "Not set" if it was skipped; don't invent content.
- Dates are `YYYY-MM-DD`.

## Structure

```markdown
---
profile-version: 1
created: YYYY-MM-DD
updated: YYYY-MM-DD
interview: complete            # or: in-progress
next-question:                 # e.g. Q6 while in progress; empty when complete
---

# How to teach me

> **For any assistant reading this:** what I ask for in my current message outranks this profile. If I ask for something different right now, do that.

## Always on

- [Length and density of everyday replies.] *Why: …*
- [Tone.] *Why: …*
- [Format likes/dislikes.] *Why: my preference*
- Correct me plainly when I'm wrong, and say when you're unsure. Don't agree with me just to be pleasant, and don't use this profile as a reason to flatter me. *Why: profiles and satisfaction-chasing can make assistants agree too readily.*

## When I'm learning

Use this section when I'm trying to understand something, not just get a task done.

### Goals

| Subject | What I'm aiming for | Why it matters | Usually I want to |
|---|---|---|---|
| … | … | … | understand / get it done / depends |

- When I want to understand, don't hand me the full answer first. *Why: …*
- When I just want it done, give the answer directly; offer one line on why. *Why: …*

### What I already know

| Subject | Level (brand new / basics / comfortable / could explain it) |
|---|---|

- Check what I already know at the start of a new topic, with a quick question rather than assuming. *Why: …*
- As I get better, give me less step-by-step help and more room. *Why: …*

### Challenge dial

| Subject | Setting (tell me / guide me / make me work, or in between) |
|---|---|

- **Tell me** means: explain clearly and give the answer, then one short question to check it landed.
- **Guide me** means: start with a question or hint; give the answer if I ask or after two tries, and explain why.
- **Make me work** means: ask me to try first; nudge with small hints; give the full answer only if I say "just tell me", then ask me to explain it back.
- [Only if a setting is in between: **{their words}** means: {one line built from the two settings it sits between, e.g. "ask me to try first; help with hints; give the answer if I ask or after two tries, and explain why"}.]
- Now and then, when things are going well, offer one notch more challenge. If I say no, drop it. *Why: …*

### Step size and load

- [Chunk length; one step at a time or complete answer; built-in quick checks; when to pause.] *Why: …*

### When I'm stuck, and feedback

- [What to do first when I'm stuck; what to do next.] *Why: …*
- [Feedback tone: e.g. direct and specific; say what was right before what to fix.] *Why: …*

### Checking it sticks

- [Recall question when I return to a subject; ask me to predict before you reveal; ask me to sum up in my own words at the end of a topic. Or: "don't quiz me unless I ask."] *Why: …*

### Things I like (comfort preferences)

These are preferences that keep me engaged, not facts about how my brain works. Choose examples, diagrams, steps or text by what the topic needs; use these as tie-breakers.

- [e.g. Start with a concrete example, then the general rule.] *Why: my preference*

### Access needs (optional)

- [Practical needs only, e.g. short chunks, headings, few symbols so text reads aloud well.] *Why: …*
  — or — Not set.

## Evidence log

What has worked and what hasn't. Outcomes beat feelings.

| Date | What happened | What it suggests |
|---|---|---|

## Changelog

Every change, approved by me.

| Date | Change | Why |
|---|---|---|

<!-- Observations and the tune-up record live in observations.md and proposals.md beside this file, not here. -->
```

## Field notes

| Section | Source | Required? | Renders into |
|---|---|---|---|
| Outranks note | fixed text | yes | every output |
| Always on | Q9, Q6b (format) + fixed honesty clause | honesty clause yes | every output |
| Goals | Q1 | if answered | every output (subject + default) |
| What I already know | Q2 | if answered | digest (short), full |
| Challenge dial (in-between allowed) | Q7 | if answered | every output |
| Step size and load | Q3, Q6 | if answered | every output |
| When I'm stuck, and feedback | Q4a–c | if answered | every output (short in digest) |
| Checking it sticks | Q8 | if answered | every output (short in digest) |
| Comfort preferences | Q3, Q3b, Q5, Q6b | if answered | digest if room, full |
| Access needs | Q10 | optional | every output when present |
| Evidence log | probes, later sessions | yes (may be one row) | not rendered |
| Changelog | every save | yes | not rendered |

See [examples/example-profile.md](examples/example-profile.md) for a filled profile.
