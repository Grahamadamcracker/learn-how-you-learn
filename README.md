# Learn How You Learn

*Draft README, phase 1. Name, licence and repository are not yet confirmed.*

Teach your AI how to teach you.

Learn How You Learn is a short interview (5 to 7 minutes) about how you learn. It writes a short **learning profile** that belongs to you, then turns it into instructions you can paste into Claude, ChatGPT, Gemini, Cursor or any other AI assistant, so they explain things at the right level, in the right size of steps, and with the amount of challenge you choose.

## What it does

1. **Asks you about 10 short questions**, one at a time (5 to 7 minutes), using your app's question box where it has one. What you want to learn and why, what you already know, what you did the last time something was hard, what helps when you're stuck. Two of them show the same small idea explained two ways and ask which one clicked; a couple of minutes later, one quick question checks which one stuck.
2. **Lets you set a challenge dial** for each subject: *tell me*, *guide me* or *make me work*. It explains the trade-off first: working things out yourself takes longer but sticks better.
3. **Shows you what it captured** and checks for anything that doesn't add up, before saving anything.
4. **Writes your profile** (`profile.md`), a plain document you own and can edit.
5. **Makes versions for each app:** a short digest (under 1,500 characters) for ChatGPT and Gemini, a fuller version (under 5,000) for Claude, and a snippet for `AGENTS.md` and Cursor, with plain step-by-step instructions on where to paste each.

You can skip any question, stop and pick up later, or redo any part.

## What it won't do

- **It won't call you a "visual learner"** or any other type. Research shows that matching teaching to a learning-style label doesn't help people learn. Your likes are recorded as preferences, and the AI is told to pick examples, diagrams or text based on what the topic needs. See [EVIDENCE.md](EVIDENCE.md).
- **It won't ask for a diagnosis.** The optional access question asks what helps ("shorter chunks", "fewer symbols so it reads aloud well"), not why.
- **It won't make your AI agree with you more.** Every profile tells the assistant to correct you plainly and never agree just to please you.
- **It won't override you.** Every version says that what you ask for right now beats the profile.
- **It won't change your profile behind your back.** Changes are shown to you first and need a yes.

## An honest caveat

**It isn't yet proven that a stored learning profile helps people learn more.** In a 2026 randomised trial by Google and Eedi with 1,179 learners, giving the AI a learner's history did not beat just giving it the question, mostly because the AI didn't act on the history. This project is built around that finding: the profile is written as direct instructions so it changes what the assistant actually does, and we're building tests to check that it does. Treat it as a well-grounded experiment, not a guarantee. Details in [EVIDENCE.md](EVIDENCE.md).

## How to use it

### In Claude Code and Cowork (as a plugin)

This repository holds two plugins. Install the first; the second is optional.

```text
/plugin marketplace add Grahamadamcracker/learn-how-you-learn
/plugin install learn-how-you-learn@learn-how-you-learn
```

Then say something like *"Help me set up my learning profile."*

**Optional add-on: automatic loading.** `learn-how-you-learn-auto` loads your profile at the start of every session and notes what works for later tune-ups (see "Keeping it up to date").

```text
/plugin install learn-how-you-learn-auto@learn-how-you-learn
```

The add-on is two small shell scripts run by hooks, so on Windows it needs a Unix-style shell such as Git Bash. It is available from this repository only: Anthropic's plugin directory accepts hooks only from Verified organizations, so the directory listing is the first plugin alone.

### In Claude apps (as a skill)

Add the `plugins/learn-how-you-learn/skills/learn-how-you-learn` folder as a skill, then say *"Help me set up my learning profile."*

### In ChatGPT, Gemini or anything else

Open [portable-interview.md](plugins/learn-how-you-learn/prompts/portable-interview.md), copy the prompt inside the box, paste it into a new chat and send. At the end it gives you a digest to paste into the app's settings, and a full profile to keep.

## What's in this repository

```
.claude-plugin/marketplace.json             lists the two plugins below
plugins/learn-how-you-learn/                the main plugin (skill only)
  skills/learn-how-you-learn/SKILL.md       the skill: interview, confirm, write, render, redo, tune-up
  skills/learn-how-you-learn/references/
    quick-start-questions.md                the full interview script
    profile-schema.md                       what profile.md contains
    tune-up.md                              how tune-ups work and what they may propose
    evidence-notes.md                       the research behind each section, short form
    deeper-modules.md                       optional later modules (outlines)
    render-rules.md                         how to make each output, limits, what to cut
    templates/                              digest, full, AGENTS.md/Cursor snippet, paste steps
    examples/                               a filled profile and its three renders
  prompts/portable-interview.md             one copy-paste interview prompt for any assistant
  prompts/tune-up.md                        one copy-paste tune-up prompt for any assistant
  evals/                                    two tests of the skill alone
plugins/learn-how-you-learn-auto/           optional add-on (hooks)
  hooks/                                    session-start loading and signal noting
  evals/                                    six tests of behaviour with a profile loaded
EVIDENCE.md                                 research and prior art, with references
LICENSE                                     MIT
```

The example renders were counted on 2026-12-06: digest 1,405 characters (limit 1,500), full 2,993 (limit 5,000), AGENTS.md snippet 1,000.

## Keeping it up to date

Your profile improves through **tune-ups**: a two-minute review that proposes at most three small changes, each shown as *now / proposed / because*, for you to approve, edit or skip. Nothing changes without your yes.

- **In Claude Code and Cowork, with the automatic-loading add-on installed:**
  - Your profile loads by itself at the start of every session.
  - The assistant jots a one-line note when something about its teaching clearly worked or didn't (for example, you got a recall question right, or asked for a shorter explanation).
  - When your message contains a clear signal such as "explain that another way", the add-on notes the *kind* of signal and the date. **Your message is never stored.**
  - Notes live in `observations.md` in your profile folder, in plain text you can read or delete. Nothing leaves your computer.
  - After three or more notes from two or more sessions, the assistant offers a tune-up.
  - To switch all of this off, create an empty file named `hooks-off` in `~/.claude/learning-profile/`.
- **In chat apps (Claude, ChatGPT, Gemini):** nothing is watched. Your digest asks the assistant to offer a tune-up every few weeks, or you can paste [the tune-up prompt](plugins/learn-how-you-learn/prompts/tune-up.md) whenever you like, then paste the new digest over the old one.

Tune-ups follow rules meant to keep the profile honest: results (did you remember it?) outrank feelings, a challenge setting is never lowered just because something felt hard, and the "correct me plainly" line can't be proposed away.

## Roadmap

- **Phase 1 (done):** interview skill, profile schema, renders, portable prompt.
- **Phase 2 (done, lightly tested):** automatic loading, noticing what works, and tune-ups. See "Keeping it up to date" above.
- **Phase 3 (first pass done):** eight tests, each run with and without the plugin: six in `plugins/learn-how-you-learn-auto/evals/` (profile loaded by the hook) and two in `plugins/learn-how-you-learn/evals/` (the skill alone). Run `claude plugin eval .` from either plugin folder. On the first runs the plugin changed behaviour in the intended direction in every case that should differ; one check (no filler in the opening line) fails intermittently. Run counts are small so far.
- **Phase 4 (released on GitHub):** two plugins in one marketplace. The main plugin is being submitted to Anthropic's plugin directory; the hooks add-on stays GitHub-only.

## Privacy

Nothing is sent to this project's authors, and everything it stores is plain text on your own computer. See [PRIVACY.md](PRIVACY.md).

## Contributing

Two rules matter most: keep every question original (never copy items from published questionnaires), and keep the language plain enough for someone who has never edited a settings file. If you change a question or the digest shape, update [portable-interview.md](plugins/learn-how-you-learn/prompts/portable-interview.md) to match.

## Licence

MIT. See [LICENSE](LICENSE).
