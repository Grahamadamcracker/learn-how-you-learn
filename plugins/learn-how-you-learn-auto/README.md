# Learn How You Learn: automatic loading (optional add-on)

Install the `learn-how-you-learn` plugin first and make a profile, then install this add-on in Claude Code:

```text
/plugin install learn-how-you-learn-auto --marketplace Grahamadamcracker/learn-how-you-learn
```

This add-on then:

- loads your profile at the start of every Claude Code or Cowork session, and
- notes the *kind* of clear teaching signal in your messages (for example "explain that another way") with the date, for later tune-ups. Your message is never stored, and nothing leaves your computer.

Switch it off without uninstalling: create an empty file named `hooks-off` in `~/.claude/learning-profile/`.

The hooks are small shell scripts; on Windows they need a Unix-style shell such as Git Bash. This add-on is distributed from GitHub only, because Anthropic's plugin directory accepts hooks only from Verified organizations.

`evals/` holds the tests that need a profile loaded; run them from this folder with `claude plugin eval .` (see the repository README).
