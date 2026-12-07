# Render rules

How to compile `profile.md` into the outputs people paste into their assistants. Always render from `profile.md`; never edit a render by hand and let it drift.

## Rules for every render

1. **Open with the outranks line.** "What I ask for right now outranks this profile."
2. **Keep the honesty clause.** In short form: "Correct me plainly when I'm wrong; never agree just to please me."
3. **Keep the content-decides-format line.** "Choose examples, diagrams or text by what the topic needs." Comfort preferences come after it, as tie-breakers.
4. **Imperative, first person, plain words.** "Give me a hint first", not "The user benefits from hints".
5. **Turn dislikes into things to do.** A vague dislike gets followed loosely; a concrete behaviour gets followed. If the profile says no praise, flattery or filler, render it as: "No opening remark about me or my question, no praise, no filler." (In tests, "skip the praise and filler" alone still produced openers like "Good one to dig into". Don't write "start with the substance" or "answer first" here for someone whose subjects are set to hints first: in tests that pulled replies towards giving the answer straight away.) Do the same for other dislikes where you can: "too long" becomes a length to aim for; "jargon" becomes "explain each term the first time you use it".
6. **No labels, no diagnoses, no personal details.** Only what's in the profile's teaching sections.
7. **Drop** the *Why* notes (except in `full.md`, where a few may stay if there's room), the evidence log, the changelog and the YAML header.
8. **Skipped sections** are left out of renders, not written as "Not set".
9. **Close with the change line.** "If something here isn't working for me, say so and suggest a change; don't change how you teach me silently. Every few weeks, offer me a quick tune-up of this profile."

## What to keep when space is tight

Cut from the bottom of this list first. Never cut items 1–4.

1. Outranks line
2. Honesty clause
3. Each subject with its learn/finish default and challenge setting, and what the settings mean
4. Access needs (if any)
5. Hints before answers when learning; check what I know at the start of a topic; fade help as I improve
6. Step size
7. When I'm stuck
8. Checking it sticks
9. Content-decides-format line + comfort preferences
10. Everyday reply length and tone
11. Occasional step-up offer
12. Change line
13. Levels per subject (fold into item 3 as "beginner" etc. if room)

To trim without cutting: merge lines, shorten subject descriptions to 2–4 words, describe the dial settings once rather than per subject.

## Outputs

| File | For | Hard limit | Aim for | Template |
|---|---|---|---|---|
| `digest.txt` | ChatGPT custom instructions (one box), Gemini saved info, any small box | 1,500 characters | 1,100–1,400 | [templates/digest.md](templates/digest.md) |
| `full.md` | Claude preferences or project instructions, ChatGPT paid tiers, Claude Code | 5,000 characters | 2,500–4,500 | [templates/full.md](templates/full.md) |
| `agents-snippet.md` | `AGENTS.md`, Cursor rules, other coding assistants | 3,000 characters (our own limit, to keep repository instruction files lean) | 1,000–2,000 | [templates/agents-snippet.md](templates/agents-snippet.md) |
| `paste-steps.md` | The person | none | only the apps they use | [templates/paste-steps.md](templates/paste-steps.md) |

**Characters, not words.** Limits count every character, including spaces and line breaks. If you can run code, count with it (e.g. Python `len(text)`) and report the count to the person. If you can't, keep to the template's line budget, which is sized to fit with room to spare.

`digest.txt` is plain text: no Markdown headings, bold or tables, because many boxes show them literally. Short dashes for list items are fine.

## Checking a render

Before handing over a render, check:

- [ ] Under its hard limit (counted, if you can).
- [ ] Opens with the outranks line; includes the honesty clause.
- [ ] Every subject in the profile appears, with its default and dial setting (digest may merge them).
- [ ] Access needs appear if the profile has any.
- [ ] No style labels, no diagnoses, no names or personal details.
- [ ] Nothing in the render that isn't in the profile.

## Worked example

From [examples/example-profile.md](examples/example-profile.md):

- [examples/example-digest.txt](examples/example-digest.txt)
- [examples/example-full.md](examples/example-full.md)
- [examples/example-agents-snippet.md](examples/example-agents-snippet.md)

Counted with Python `len()` on 2026-12-06: digest 1,405 of 1,500; full 2,993 of 5,000; agents snippet 1,000 of 3,000. A profile with more subjects or longer answers will run larger, so count each real render.
