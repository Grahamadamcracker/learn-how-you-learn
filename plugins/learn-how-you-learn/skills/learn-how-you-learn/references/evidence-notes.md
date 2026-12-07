# Evidence notes

Short notes tying each profile section to the research behind it. Use them to write the one-line *Why* notes in `profile.md`, and to answer "why are you asking this?" in plain words. Full references are in `EVIDENCE.md` at the repository root; the short form here is enough to run the skill on its own.

## The overall shape

Two independent efforts to make AI tutors teach well, Google's LearnLM work (Jurenka et al. 2024) and OpenAI's Study Mode (2025), settled on the same five principles: get the learner doing things, don't overload them, help them notice what they know, keep them curious and motivated, and adapt to their goals and level. LearnLM also showed that writing the teaching approach as explicit instructions the model follows works ("pedagogical instruction following", LearnLM team 2024). That is why the profile is a list of plain instructions.

## Section by section

| Section | Why it's there | Plain-language *Why* note | Source |
|---|---|---|---|
| Outranks note | Profiles go stale; the person in front of you knows what they need today. | *My current request knows more than an old profile.* | Design principle (prior art: teach-profile-skills) |
| Honesty clause | People rate agreeable, disempowering answers more highly, and stored memory profiles can make models more sycophantic. | *Assistants with a profile can drift into agreeing with me; I want the truth.* | Anthropic 2026; Jain et al. 2025 |
| Goals, learn vs finish | Many requests are for a direct answer, which is fine for finishing a task but undermines learning when the goal is to understand. | *Being handed answers while learning can feel helpful but leave me knowing less.* | Anthropic Education Report 2025 (~47% of student chats direct answer-seeking); Bastani et al. 2025 |
| Hints before answers (when learning) | Students with unguarded AI help did better in practice and worse on the exam (about 17% lower); a hint-giving version avoided most of the harm. | *Answer-first help can raise practice scores but lower real learning.* | Bastani et al., PNAS 2025 |
| What I already know, re-check, fade help | The same explanation helps beginners and gets in the way of people who already know the basics (expertise reversal). Prior knowledge is the strongest single factor. | *The right amount of help depends on what I already know, and that changes.* | Kalyuga 2007 |
| Challenge dial | Effortful practice works, but forced friction gets bypassed (learners skip tutors that won't help), and having a choice supports motivation. So the learner sets the level, and the assistant occasionally offers more. | *Working it out sticks better, but I choose how hard, per subject.* | Dunlosky et al. 2013; Khanmigo RCT (NBER w35620); Patall et al. 2008 |
| Step size and load | Working memory is limited; breaking material into steps and pausing reduces overload, especially for beginners. Worked examples help novices. | *Smaller steps keep me from overloading.* | LearnLM / Study Mode principles; Barbieri et al. 2023 |
| When I'm stuck, feedback | Belief in one's ability (self-efficacy) is one of the strongest correlates of how well adults do; how struggle is handled affects whether people persist. | *How you handle me being stuck affects whether I keep going.* | Richardson et al. 2012 |
| Checking it sticks | Practice testing and spacing are among the most reliable ways to improve memory; predicting before seeing the answer and explaining back help people notice gaps. | *Quick recall checks make learning last.* | Dunlosky et al. 2013; Cepeda et al. 2006 |
| Comfort preferences | Matching teaching to a "learning style" does not improve learning, but honouring preferences supports motivation. So preferences are tie-breakers and the content decides the format. | *My preference, used as a tie-breaker; the topic decides the format.* | Pashler et al. 2008; Rogowsky et al. 2015, 2020; Mayer (multimedia learning); Patall et al. 2008 |
| Access needs | Text-to-speech tools help comprehension for readers with reading difficulties; clear structure and chunking are low-cost supports. Evidence for attention-related supports is thinner. | *This makes reading and focusing easier for me.* | Wood et al. 2018 |
| Evidence log and probe checks | People misjudge what helps them: spaced or harder practice often feels worse but works better. So preferences are paired with small outcome checks. | *What actually stuck matters more than what felt good.* | Kornell & Bjork 2008; Deslauriers et al. 2019 |

## What we avoid, and why

- **Style labels** ("visual learner" etc.): no good evidence that matching teaching to them helps (Pashler et al. 2008; Rogowsky et al. 2015, 2020). Choose the format the content needs (Mayer).
- **Copied questionnaire items**: some well-known learning-preference questionnaires do not permit reuse. Every item in this skill is original.
- **Trusting self-report alone**: see the evidence log row above.
- **Forcing difficulty**: see the challenge dial row.

## Honest caveat

Whether a stored learner profile improves learning is **not yet proven**. In a 2026 randomised trial by Google with Eedi (1,179 learners), adding a learner's history did not beat using the question context alone, largely because the model didn't act on the history. So a profile must change what the assistant visibly does, and this project tests that. If someone asks "does this work?", say this plainly.
