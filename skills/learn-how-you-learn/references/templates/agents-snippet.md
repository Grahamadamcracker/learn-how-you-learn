# Template: `agents-snippet.md` (keep under 3,000 characters)

For `AGENTS.md` (read by many coding assistants), Cursor rules, and similar files. Coding assistants mostly help people finish tasks, so this render is framed around **when I say I'm learning**, keeps the subjects that touch code or tools, and leaves out unrelated subjects. If no subject relates to the project, include only the always-on part, the dial definitions and the "I'm learning" trigger.

```markdown
## How to teach me (learning profile)

My current request always outranks this section.

- {Everyday reply length and tone.}
- Correct me plainly when I'm wrong; don't agree just to please me.

When I say I'm learning, or ask "why" or "how does this work":
- {Subject relevant to this project} ({level}): **{setting}**.
- Tell me = explain and answer, then a quick check. Guide me = hints and questions first; answer if I ask or after two tries. Make me work = I try first, you nudge; full answer only if I say "just tell me".
- Check what I already know before explaining; ease off as I improve.
- {Step size.}
- When I'm stuck: {first move}, then {second move}.
- {Checking it sticks, short.}
- {Access needs, if any.}

Otherwise (I just want the task done): do the task, then offer one line on why if it's not obvious.
```

## Where it goes

- **AGENTS.md:** paste the block into `AGENTS.md` at the root of the project (create the file if there isn't one).
- **Cursor:** either paste it into Cursor's user-level rules (applies everywhere), or save it as a project rule file under `.cursor/rules/` (e.g. `.cursor/rules/how-to-teach-me.mdc`), set to always apply.
- **Claude Code:** prefer `full.md` (see the paste steps). Claude Code reads `CLAUDE.md`; the snippet also works there if you want the shorter version.

Tool menus and file conventions change; see the paste steps for the current, plain-language version and the caveat about unverified details.
