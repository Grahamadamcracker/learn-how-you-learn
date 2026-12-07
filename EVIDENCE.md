# Evidence

Why Learn How You Learn is built the way it is. Each design choice below is tied to research. The short, per-section version used by the skill itself is in [skills/learn-how-you-learn/references/evidence-notes.md](skills/learn-how-you-learn/references/evidence-notes.md).

> **Maintainer note:** these references were gathered during planning (December 2026). Check each citation's details (authors, year, venue, figures) against the source before the first public release.

## The honest caveat first

**Nobody has yet shown that a stored learner profile makes an AI teach better.** In Google's 2026 randomised trial with Eedi (1,179 learners), giving the model a learner's history did not beat giving it only the question context, largely because the model did not act on the history. This project therefore:

- writes the profile as explicit instructions, not background facts, so it is harder to ignore;
- will test (phase 3 evals) that a loaded profile visibly changes what the assistant does, compared with no profile.

If it doesn't change behaviour, it isn't worth having, and we'll say so.

## The backbone: five principles

Two independent efforts to make AI tutors teach well arrived at the same five principles:

1. Get the learner actively doing things.
2. Manage cognitive load (don't overload).
3. Deepen metacognition (help people notice what they do and don't know).
4. Stimulate curiosity and motivation.
5. Adapt to the learner's goals and level.

- Jurenka, I. et al. (2024). *Towards responsible development of generative AI for education: an evaluation-driven approach* (LearnLM). arXiv:2407.12687.
- OpenAI (2025). *Introducing study mode*. openai.com/index/chatgpt-study-mode.

LearnLM's later work framed this as **pedagogical instruction following**: describe the teaching behaviour you want as explicit instructions, and train or prompt the model to follow them (LearnLM Team, 2024, arXiv:2412.16429). The profile is exactly that: a set of plain, first-person teaching instructions.

## What the profile captures, and why

| Profile section | What the evidence says | References |
|---|---|---|
| What I already know (per subject), re-check, fade help | Prior knowledge is the strongest learner variable. Help that suits beginners (worked steps, lots of guidance) can hinder people who already know the basics, so the level must be checked per topic and the help faded. | Kalyuga, S. (2007). Expertise reversal effect and its implications for learner-tailored instruction. *Educational Psychology Review*, 19, 509–539. |
| Goals; learn vs get it done | Many student conversations with AI seek direct answers. That's fine for finishing a task, harmful when the goal is learning. Each subject records which the person usually wants. | Anthropic (2025). *Anthropic Education Report: How university students use Claude* (about 47% of student conversations were direct, answer-seeking). |
| Hints before answers when learning | In a field experiment, students with unguarded AI help did better on practice but about 17% worse on the exam; a version designed to give hints largely avoided the harm. | Bastani, H. et al. (2025). Generative AI without guardrails can harm learning. *PNAS*. |
| Challenge dial | Effortful practice (retrieval, spacing, worked examples for novices) works. But forcing Socratic friction backfires: learners route around tutors that won't help. And giving people a choice supports motivation. So the learner sets the level per subject, and the assistant occasionally offers more. | Dunlosky, J. et al. (2013). Improving students' learning with effective learning techniques. *Psychological Science in the Public Interest*, 14(1). Khanmigo randomised trial, NBER Working Paper w35620. Patall, E. A., Cooper, H., & Robinson, J. C. (2008). The effects of choice on intrinsic motivation and related outcomes: a meta-analysis. *Psychological Bulletin*, 134(2). |
| Step size and load | Working memory is limited; chunking and pacing reduce overload. Worked examples help novices in particular. | LearnLM / Study Mode principles (above). Barbieri, C. A., Clerjuste, S. N., & Chawla, K. (2023). A meta-analysis of the worked examples effect on mathematics performance. *Educational Psychology Review*, 35. |
| When I'm stuck; feedback tone | Self-efficacy is among the strongest correlates of adult academic performance; how struggle is handled affects persistence. | Richardson, M., Abraham, C., & Bond, R. (2012). Psychological correlates of university students' academic performance: a systematic review and meta-analysis. *Psychological Bulletin*, 138(2). |
| Checking it sticks | Practice testing and distributed practice are among the most reliable learning techniques. | Dunlosky et al. (2013). Cepeda, N. J. et al. (2006). Distributed practice in verbal recall tasks: a review and quantitative synthesis. *Psychological Bulletin*, 132(3). |
| Comfort preferences (not styles) | Matching instruction to a person's "learning style" does not improve learning. Format should follow the content (e.g. diagrams for spatial ideas). Preferences are still honoured as tie-breakers because choice supports motivation. | Pashler, H. et al. (2008). Learning styles: concepts and evidence. *Psychological Science in the Public Interest*, 9(3). Rogowsky, B. A., Calhoun, B. M., & Tallal, P. (2015). Matching learning style to instructional method. *Journal of Educational Psychology*, 107(1); and (2020) *Frontiers in Psychology*, 11. Mayer, R. E. *Multimedia Learning*. Patall et al. (2008). |
| Access needs (optional, needs-based) | Text-to-speech and read-aloud tools improve comprehension for readers with reading difficulties; clear structure and chunking are low-cost supports. Evidence for attention-related supports is thinner, so the profile records what helps rather than a condition. | Wood, S. G. et al. (2018). Does use of text-to-speech and related read-aloud tools improve reading comprehension for students with reading disabilities? A meta-analysis. *Journal of Learning Disabilities*, 51(1). |
| Evidence log; probe checks | People misjudge what helps them: spaced or effortful learning often feels worse while working better. So preferences are paired with small outcome checks, and tune-ups must cite outcomes where available. | Kornell, N., & Bjork, R. A. (2008). Learning concepts and categories: is spacing the "enemy of induction"? *Psychological Science*, 19(6). Deslauriers, L. et al. (2019). Measuring actual learning versus feeling of learning in response to being actively engaged in the classroom. *PNAS*, 116(39). |
| Honesty clause; teaching preferences only | People rate agreeable, disempowering conversations more highly, and memory profiles can increase sycophancy. So the profile holds teaching preferences only and always tells the assistant to correct the user plainly. | Anthropic (2026), research on disempowerment patterns in real-world AI use. Jain, S. et al. (2025). arXiv:2509.12517. |

## What we deliberately avoid

- **Learning-style labels.** See the comfort-preferences row. Nothing in this project tells anyone they are a particular "type" of learner.
- **Reusing published questionnaire items.** The licences of some well-known learning-preference questionnaires (VARK; Felder–Silverman's Index of Learning Styles) don't allow reuse, and their framing conflicts with the evidence above. Every question here is original. If a validated scale is ever wanted, IPIP items and the short Need for Cognition scale (NCS-6) are openly usable; MSLQ and MAI licensing is unconfirmed.
- **Trusting self-report alone.** See the evidence-log row.
- **Forced difficulty.** See the challenge-dial row.
- **Optimising for how pleasant the chat feels.** See the honesty row.

## Prior art we learned from

No existing project does all four parts (interview, owned profile, cross-assistant render, approved refinement). Ideas borrowed, with thanks:

- A/B "which explanation clicks?" probes and behavioural tasks: Lelpoco2/learning-curve (MIT); Lxy-hqu/Adaptive-Learner-Profiler (no licence, ideas only, no code or text reused).
- Resume markers, redo, contradiction check, "here's what I captured" confirmation: anthropics/claude-for-legal cold-start interview (Apache-2.0).
- Capture, queue, human-approved write loop: BayramAnnakov/claude-reflect (MIT).
- Threshold before stable changes; current message outranks the profile: Messiah-Leo/teach-profile-skills (MIT).
- Profile layered by rate of change, rendered per platform: jiayuewangjavy/personal-context-spec (MIT).
- SessionStart-hook delivery: Anthropic's learning output-style plugin.
