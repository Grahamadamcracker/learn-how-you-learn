# Privacy

Last updated: 6 December 2026

Learn How You Learn is a set of instructions and templates that run inside the AI assistant you already use. The project has no server, no account system and no analytics. **Its authors receive no data from you.**

## What is stored, and where

- **Your learning profile** and the versions made from it (`profile.md`, `digest.txt`, `full.md`, `agents-snippet.md`, `paste-steps.md`), plus, if you use tune-ups, `observations.md` and `proposals.md`. These are plain text files on your own computer, normally in `~/.claude/learning-profile/`. In a chat app with no file access, they exist only as text in your conversation until you save them yourself.
- The profile is meant to hold teaching preferences only: subjects, goals, how you like explanations, and optional practical reading or focus needs. The skill is instructed not to record names, employers, health conditions or other personal details.

## What the optional add-on does (`learn-how-you-learn-auto`)

- At the start of a session it reads your profile file and gives it to the assistant.
- When one of your messages contains a clear teaching signal (for example, asking for an explanation another way), it writes one line to `observations.md` with the date, a short session tag and the kind of signal. **It does not store your message.**
- It makes no network requests.

## What is sent elsewhere

Nothing is sent by this project. Your conversations, including the interview and anything you paste into an assistant's settings, are handled by the provider of that assistant (for example Anthropic, OpenAI or Google) under their own terms and privacy policies.

## Your control

You can read, edit or delete any of the files at any time. Deleting the `learning-profile` folder removes everything this project has stored. Uninstalling the plugins removes the skill and the hooks.

## Questions

Open an issue at https://github.com/Grahamadamcracker/learn-how-you-learn/issues
