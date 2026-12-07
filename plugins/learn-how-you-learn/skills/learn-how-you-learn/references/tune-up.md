# Tune-up

A tune-up reviews what has happened since the profile was last changed and proposes small edits. The person approves, edits or skips each one. **Nothing is written without a yes.**

Takes 2 to 4 minutes. Run it when the person asks ("tune up my profile", "what's been working?"), or offer it when the observation queue is ready (see "When to offer").

## Files

All beside `profile.md` (normally `~/.claude/learning-profile/`):

| File | What it is | Who writes it |
|---|---|---|
| `observations.md` | Append-only list of things noticed, one line each | The assistant during sessions; the add-on's prompt hook |
| `proposals.md` | The record of each tune-up: what was proposed and what the person decided | The tune-up |

### Observation line format

```text
- [ ] 2026-12-06 | s:ab12cd34 | outcome | recall | Answered the question on last session's topic correctly.
```

Fields, separated by ` | `:

1. `- [ ]` not yet reviewed; `- [x]` reviewed in a tune-up.
2. Date, `YYYY-MM-DD`.
3. `s:` plus a short session id (any short tag that is the same within one session and different across sessions; in chat with no id, use the date and a letter, e.g. `s:1206a`).
4. Kind: `outcome` (something that shows whether learning happened: a recall check right or wrong, a task done unaided), `request` (the person asked for a change in how they're taught), or `signal` (a softer sign: lost the thread, said it clicked, declined a challenge).
5. Area: one of `length`, `format`, `reframe`, `step-size`, `challenge`, `recall`, `stuck`, `feedback`, `level`, `other`.
6. One plain sentence. **No quotes from the conversation and no personal details**: describe what happened to the teaching, not what the conversation was about beyond the subject name.

### What to note during a session

When the profile is loaded and the person is learning (not just getting a task done), add one line when any of these happens. At most three lines a session; skip anything doubtful.

- A recall or quick check was answered right, wrong or skipped.
- They asked for it another way, shorter, slower, or in a different layout.
- They accepted or declined a step up in challenge, or said "just tell me" on a subject set to work harder.
- They showed their level has moved (needed less help than the profile suggests, or more).
- They said something clearly worked or clearly didn't.

Lines whose sentence starts with `Auto:` were written by the add-on's prompt hook from a phrase in the person's message. They are weak signals: the hook can't tell a remark about teaching from a remark about the task. Count several `Auto:` lines from one session as one, and confirm with the person before relying on them.

Don't interrupt the conversation to do this, and don't mention it unless asked. If you can't write the file, skip it.

## When to offer

Offer a tune-up, once, at a natural pause, when there are **3 or more unreviewed observations from 2 or more sessions**. One line: "I've noticed a few things about what's working for you. Want a two-minute tune-up of your learning profile?" If they say no, don't ask again that session.

In apps with no files, the digest asks the assistant to offer a tune-up now and then; the person can also paste their profile in and ask.

## Run it

1. **Gather.** Read `profile.md` and the unreviewed lines in `observations.md`. If there is no file access, use this conversation, and ask: "Anything about how AI has been explaining things lately that's worked well or badly?"
2. **Group** observations by area and match each group to the profile line it bears on.
3. **Decide what to propose** using the rules below. Three proposals at most per tune-up; pick the best-supported.
4. **Show each proposal** one at a time, in this shape, using the app's question box if it has one (Approve / Edit / Skip):

   ```text
   Change 1 of 2: step size
   Now:      Short chunks: one labelled section with a few bullets, then pause.
   Proposed: Short chunks: one labelled section with at most three bullets, then pause.
   Because:  Asked for shorter explanations in 3 sessions (6, 9 and 12 Dec).
   Evidence: requests, no outcome evidence yet.
   ```

5. **Apply** approved or edited changes to `profile.md`: update the line, add a changelog row (date, change, why), add an evidence-log row summarising the observations, set `updated:`.
6. **Record** the tune-up in `proposals.md` (date; each proposal; approved, edited or skipped), and mark the reviewed observation lines `- [x]`. Lines that were held for more evidence stay `- [ ]`.
7. **Re-render** the outputs (see [render-rules.md](render-rules.md)) and remind the person to paste the new version over the old one where they use it. With the add-on's automatic loading, Claude Code and Cowork pick it up at the next session.
8. If nothing meets the rules, say so in one line ("Nothing solid enough to change yet") and stop. That is a good outcome.

## Rules for proposals

1. **A direct request counts at once.** If the person plainly asked for a lasting change ("always give me the short version"), propose it after one observation.
2. **Otherwise wait for a pattern.** A change to a lasting line needs 3 or more observations from 2 or more sessions pointing the same way.
3. **Outcomes outrank feelings.** Say which kind of evidence each proposal rests on. "It felt hard" on its own is not a reason to lower the challenge: effort that feels harder often works better. In that case don't propose lowering it; ask instead: "This subject has felt like hard going. Keep the setting, ease it for now, or change how I give hints?"
4. **Raise as well as lower.** If checks keep going well and help is rarely needed, propose more room: a higher level, less step-by-step help, or one notch more challenge.
5. **Never propose** removing or softening the honesty clause, the "current message outranks this profile" line, or the "topic decides the format" line; adding a learner-type label; or recording a health condition, name, employer or other personal detail.
6. **Small edits.** Change one line at a time. Don't rewrite sections.
7. **Contradictory observations** (two for, two against) mean no proposal; say "mixed so far" if asked.
8. **Their answer wins.** If they skip a proposal, don't re-propose the same change until there are new observations.

## `proposals.md` format

```markdown
# Tune-up record

## 2026-12-20
- Step size: "then pause" → "at most three bullets, then pause". **Approved.** Basis: 3 requests, 3 sessions.
- Challenge (building AI agents): offered one notch more. **Skipped.** Basis: 4 recall checks right, 2 sessions.
```
