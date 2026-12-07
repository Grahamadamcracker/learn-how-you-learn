# Where to paste it

Show the person only the apps they use. Keep the wording as plain as below. App menus get renamed often: if a step doesn't match what they see, tell them to look in **Settings** for words like *personalization*, *custom instructions*, *preferences*, *saved info* or *instructions*.

> Unverified as of 2026-12: the exact limits for Claude's preferences box and Gemini's saved info, the ChatGPT box sizes beyond the 1,500-character custom-instruction fields, and how widely `AGENTS.md` is read. Phase 3 will check these on real accounts. If a box refuses the text, use the digest instead.

---

## Claude (website, desktop or phone app)

**Everywhere in Claude:**
1. Open **Settings**.
2. Find the box that asks what personal preferences Claude should consider in responses (under *Profile* or *General*).
3. Paste the contents of **full.md**. If it won't fit, paste **digest.txt** instead.
4. Save.

**Just for one project:** open the project, choose **Project instructions** (or *Set instructions*), paste **full.md**, save.

## ChatGPT

1. Open **Settings**, then **Personalization**, then **Custom instructions**.
2. Paste **digest.txt** into the box that asks what else ChatGPT should know about you (or how you'd like it to respond). Each box holds about 1,500 characters, which is why the digest is that size.
3. Make sure custom instructions are switched on, then save.

**Projects:** if you use ChatGPT Projects, open the project's instructions and paste **full.md** there for a fuller version in that project.

## Gemini

1. Open **Settings**, then **Saved info** (it may be called *Personal context* or *Instructions for Gemini*).
2. Add a new entry and paste **digest.txt**.
3. Save.

**Optional:** create a **Gem** (a custom Gemini) for learning and paste **full.md** as its instructions.

## Claude Code

**With the automatic-loading add-on installed** (`learn-how-you-learn-auto`, from the project's GitHub page): nothing to do. Your profile loads by itself at the start of every session (Cowork too).

**Without the add-on,** do this once:

1. Make sure **full.md** is saved at `~/.claude/learning-profile/full.md` (the skill does this for you).
2. Open (or create) the file `~/.claude/CLAUDE.md` and add one new line: an `@` sign followed straight away, with no space, by this path:

   ```text
   ~/.claude/learning-profile/full.md
   ```
3. Start a new Claude Code session. It now reads your profile every time.

## Cursor

Pick one:
- **Everywhere:** open Cursor's settings, find **Rules** (user rules), and paste **agents-snippet.md**.
- **One project:** save **agents-snippet.md** as `.cursor/rules/how-to-teach-me.mdc` inside the project and set it to always apply.

## Codex, Copilot and other coding tools (AGENTS.md)

Paste **agents-snippet.md** into a file called `AGENTS.md` at the top of your project (create it if it doesn't exist). Many coding assistants read this file automatically.

## Anything else

Look for a box called *custom instructions*, *about me*, *system prompt* or *preferences* and paste **digest.txt**. If there's no such box, paste the digest at the start of a new chat with: "Please follow this for our whole conversation."

---

## When your profile changes

Each time you redo part of your profile, the files are re-made. Paste the new version over the old one in each place you used. (Pasting adds nothing on its own; replace the old text.)
