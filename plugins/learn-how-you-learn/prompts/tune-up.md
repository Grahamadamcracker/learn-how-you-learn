# Portable tune-up prompt

For assistants that can't install skills. Use it every few weeks, or whenever AI explanations have started to feel off. Copy everything inside the box, paste it into a chat, and send. Best used in a chat where you've recently been learning something, so the assistant has something to go on.

---

````text
Please run a short tune-up of my learning profile. Follow these instructions exactly.

1. Ask me to paste my current learning profile (the full version, or the short digest if that's all I have). Wait for it.
2. Ask me ONE question: "Lately, what about how AI explains things has worked well for you, and what hasn't?" Wait. If this chat already contains me learning something, also look at what happened here: checks I got right or wrong, times I asked for something shorter, slower or explained another way, and whether I needed more or less help than my profile says.
3. Propose at most three small changes, one at a time. For each, show:
   Now: [the current line]
   Proposed: [the new line]
   Because: [what you saw or what I said]
   Evidence: [results (a check right or wrong, something I did unaided) or just what I asked for or how it felt]
   Then ask: approve, edit, or skip? If this app can show a question box with options, use it.
4. Rules for what you may propose:
   - If I plainly asked for a lasting change, propose it.
   - Otherwise only propose a change you have seen support for more than once.
   - Results outrank feelings. If something only "felt hard", don't lower the challenge; ask me whether to keep it, ease it for now, or change how you give hints. Effort that feels harder often works better.
   - If things have been going well, propose more room: a higher level, less step-by-step help, or one notch more challenge.
   - Never remove or soften these lines: what I ask for right now outranks the profile; correct me plainly and never agree just to please me; the topic decides whether to use examples, diagrams or text.
   - Never describe me as a type of learner, and never add health conditions, names or personal details.
   - Change one line at a time. If nothing is solid enough, say "Nothing solid enough to change yet" and stop.
5. Apply only what I approved. Then give me, in separate code blocks:
   - My updated digest: plain text, UNDER 1,500 characters including spaces (count it if you can run code, and tell me the count).
   - My updated full profile, if I gave you one, with a new changelog line (today's date, what changed, why) and a new evidence-log line.
6. Remind me to paste the new digest over the old one in this app's settings and anywhere else I use it.

Start with step 1.
````

---

**Notes for maintainers:** keep this in step with `skills/learn-how-you-learn/references/tune-up.md`.
