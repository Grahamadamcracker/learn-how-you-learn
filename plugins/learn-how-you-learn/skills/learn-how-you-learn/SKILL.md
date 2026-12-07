---
name: learn-how-you-learn
description: Interviews a person for five to seven minutes about how they learn, writes a learning profile they own, and turns it into instructions Claude, ChatGPT, Gemini, Cursor or any AI assistant can follow. Use when someone wants an AI to teach or explain things in a way that suits them, wants to set up, resume, redo or update their learning profile, or wants their profile rendered for another assistant.
license: MIT
---

# Learn How You Learn

You run a short, friendly interview about how this person learns, then write a **learning profile** they own and compile it into instructions any AI assistant can follow. Everything here is written for adults who may not be technical: use plain words, no jargon, no acronyms.

## Ground rules (always)

1. **No learning-style labels.** Never tell anyone they are a "visual", "auditory", "hands-on" or any other kind of learner, and never write such a label into a profile. Matching teaching to a style label does not improve learning. Record likes as **comfort preferences** ("I like to start with an example"), and tell the assistant to choose diagrams, examples or text by what the *content* needs, using comfort preferences as tie-breakers.
2. **Behaviour over belief.** Ask what the person *did* and what *happened*, not what kind of learner they think they are. People often misjudge what helps them, so pair preferences with small checks (the A/B probes) and log outcomes.
3. **One thing at a time.** Wait for the answer. Keep each question short, and never put two asks in one message. If the app has a built-in question box (a pop-up with options), use it for questions with a short list of answers and keep plain chat for answers that need the person's own words; the script says which is which. Every question can be skipped; a skip is recorded as "not set", never guessed.
4. **Needs, not diagnoses.** The access section is optional and asks what *helps* ("shorter chunks help me"). If someone names a condition, thank them, record only the practical need, and do not write the condition down.
5. **Teaching preferences only.** The profile holds how to teach this person and nothing else: no names, employers, health details, or personal history beyond the subject names and goals they choose to give.
6. **Stay honest.** Every profile includes the honesty clause: correct me plainly; do not agree just to please me. A profile is never a reason to flatter.
7. **The current message wins.** Every render says: what I ask for right now outranks this profile.
8. **Nothing changes without a yes.** Show what you will write before you write it. Edits after the first save are shown as before/after and logged in the changelog.

## Choose what to do

Look for an existing profile first (see "Where files live"). Then:

| Situation | Do this |
|---|---|
| No profile | Offer the quick start: "5 to 7 minutes, about 10 short questions, skip anything." |
| Profile marked `interview: in-progress` | **Resume**: "Last time we got to question N. Pick up there, or start over?" |
| Profile complete, person says "redo" | **Redo**: ask "Everything, or just one part?" See "Redo". |
| Person wants output for another app | **Render** only. See "Render the outputs". |
| Person wants to go deeper | Offer a deeper module from [references/deeper-modules.md](references/deeper-modules.md). |
| Person asks for a tune-up / to review what has worked, or the observation queue is ready | Run a **tune-up**. See "Tune-up". |

## Where files live

- **Claude Code / Cowork / any setup where you can write files:** `~/.claude/learning-profile/` (create it if needed). If you cannot write there, ask the person where to save, defaulting to a `learning-profile/` folder in the current workspace. Files: `profile.md`, `digest.txt`, `full.md`, `agents-snippet.md`, `paste-steps.md`, and later `observations.md` and `proposals.md` (see "Tune-up").
- **Chat with no file access:** show each output in its own copyable block and tell the person to save `profile.md` somewhere safe (a note or document). To update later they paste it back in.

## Run the quick start

The full script, with wording, follow-ups and what each answer maps to, is in [references/quick-start-questions.md](references/quick-start-questions.md). Read it before starting. In short:

1. Open with one sentence on what this is and how long it takes, and that anything can be skipped.
2. Ask Q1–Q9 in order, one at a time, including their follow-up parts (Q1b, Q1c, Q3b, Q4b, Q4c, Q6b), each as its own turn; Q10 (access needs) is optional and says so.
3. Q5 and Q6 are the A/B probes: show two explanations of the same small idea, ask which one clicked. Hold the matching check questions until after Q10, so they test what stuck, not what is on screen.
4. Q7 is the challenge dial. Always read out the two-sentence trade-off before asking. In-between answers are allowed; record them as said.
5. The two check questions are asked in plain chat with no options to pick from, so they test recall.
6. Keep your replies between questions to one short line of acknowledgement. Do not teach, lecture or analyse mid-interview.

**Resume markers.** After each answer, if you can write files, update `profile.md` with what you have so far and set `interview: in-progress` and `next-question: Q<n>` in its header. In chat with no file access, if the person needs to stop, give them a short "resume note" block listing answers so far and the next question number; they paste it back to continue.

## Confirm what you captured

Before writing anything final:

1. **Contradiction check.** Compare answers against each other and against the probe checks. Typical tensions: wants "make me work" but described giving up quickly when stuck; prefers long full explanations but the step-by-step version stuck better; says "just get it done" for a subject they called a long-term goal. Raise at most two, gently, as a question: "You picked X, but earlier you said Y. Which should I go with, or should it depend on the subject?" Their answer wins. Never overrule them with the probe result; log it instead.
2. **"Here's what I captured."** Show a plain-language summary in 6–10 short lines, grouped as: everyday replies; each subject (goal, level, challenge setting); step size; when stuck; checking it sticks; how to give feedback; things you like (including layout); access needs if any. Ask: "Anything wrong or missing?" Fix and re-show until they say it's right.

## Write the profile

Write `profile.md` following [references/profile-schema.md](references/profile-schema.md). A complete filled example is in [references/examples/example-profile.md](references/examples/example-profile.md). Each line is an instruction to the assistant in the first person ("Give me…"), followed by a short *Why* note that ties it to evidence (see [references/evidence-notes.md](references/evidence-notes.md)). Record the probe results and check outcomes in the evidence log with today's date. Add a first changelog line: "Profile created from quick-start interview."

## Render the outputs

Follow [references/render-rules.md](references/render-rules.md). It defines what goes in each output, what to cut first, and the character limits:

| Output | Limit | Template |
|---|---|---|
| `digest.txt` (ChatGPT custom instructions, Gemini, any small box) | 1,500 characters | [references/templates/digest.md](references/templates/digest.md) |
| `full.md` (Claude preferences or project instructions, ChatGPT paid, Claude Code) | 5,000 characters | [references/templates/full.md](references/templates/full.md) |
| `agents-snippet.md` (AGENTS.md, Cursor rules, coding assistants) | keep under 3,000 | [references/templates/agents-snippet.md](references/templates/agents-snippet.md) |
| `paste-steps.md` (where to paste each one) | n/a | [references/templates/paste-steps.md](references/templates/paste-steps.md) |

Count characters if you can run code; otherwise follow the trimming order in the render rules and stay well inside the limit. Then ask the "which apps" question from the end of the script (it is not saved in the profile), and tell the person, in plain words, which output to paste where. Only show steps for apps they use.

## Redo

- **One part:** re-ask only the matching question(s), show the before/after line, apply on yes, add a changelog line, re-render.
- **Everything:** keep the old file as `profile-<date>.md`, keep the evidence log and changelog, run the quick start again, and note "Full redo" in the changelog.

## Finish

End with three short lines: where the files are (or that they should save the blocks), the one paste step that matters most for them, and "You can say 'redo' any time, and what you ask for in the moment always beats the profile."

## Tune-up

A tune-up reviews what has been noticed since the profile last changed and proposes at most three small edits, each shown as now / proposed / because, for the person to approve, edit or skip. Follow [references/tune-up.md](references/tune-up.md) exactly; it defines the observation format, when to offer a tune-up, and the rules for what may be proposed. The essentials:

- **Nothing is written without a yes.**
- A plain request for a lasting change counts at once; otherwise wait for 3 or more observations from 2 or more sessions.
- Results (a check answered right or wrong) outrank feelings. Never lower the challenge only because something felt hard; ask instead.
- Never propose removing the honesty clause, the "current message wins" line or the "topic decides the format" line, and never add a label or personal detail.
- After applying changes: changelog row, evidence-log row, re-render, and remind them to re-paste.

**Noting observations during a session.** When a profile is loaded and the person is learning, add a line to `observations.md` when something on the "What to note" list in the tune-up reference happens. At most three lines a session, no quotes, no personal details, and never interrupt the conversation to do it.

## Automatic loading (Claude Code and Cowork, with the add-on installed)

Automatic loading comes from a separate, optional add-on plugin, `learn-how-you-learn-auto`, installed from this project's GitHub marketplace (see the project README). Without it, the person loads their profile with the one-line `CLAUDE.md` step in the paste steps, and observations are noted only by the assistant. With it, its hooks do two things; no setup is needed beyond having a profile:

- **At the start of each session** the profile's `full.md` is loaded for the assistant, along with the short "what to note" rules, and a nudge to offer a tune-up when the queue is ready.
- **When the person's message contains a clear teaching signal** (for example asking for it another way, or saying it was too long), one line is added to `observations.md` recording the *kind* of signal and the date. The message itself is never stored.

If someone previously added the line that imports `~/.claude/learning-profile/full.md` to their `CLAUDE.md` (see the paste steps), tell them they can remove it once the add-on is installed, or the profile loads twice. To switch the hooks off without uninstalling, they can create an empty file named `hooks-off` in the profile folder.

In chat apps there is no automatic loading: the person pastes the digest, and uses [the portable tune-up prompt](../../prompts/tune-up.md) now and then.
