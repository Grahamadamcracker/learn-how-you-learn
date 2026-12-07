# Learn How You Learn — build plan

Planned 2026-12-06. This file is the brief for the build session.

## 1. What it is

An open-source skill + plugin that (1) interviews an adult about how they learn, (2) writes a user-owned learning profile, (3) compiles that profile into instructions any AI assistant can follow, and (4) refines it over time through proposed edits the user approves.

## 2. Decisions already made (by the owner)

| Topic | Decision |
|---|---|
| Science stance | Evidence-first. Preferences are captured for engagement, never as "learning style" labels. |
| Audience | Any adult AI user (non-technical first). |
| V1 scope | Portable core plus Claude Code / Cowork automation (hooks). |
| Reach | Two modes in one profile: light always-on section + fuller "when I'm learning" section. |
| Challenge | User-set dial, per goal. The AI honours it and occasionally offers a step up. |
| Improvement | AI proposes edits with reasons; nothing changes without a yes. |
| Intake | Staged: ~5 minute quick start, optional deeper modules later. |
| Sensitive info | Optional, needs-based wording ("shorter chunks help me"), never diagnoses. |

## 3. Evidence the design rests on

Backbone: the five principles Google's LearnLM rubric and OpenAI's Study Mode independently converge on — active learning, manage cognitive load, deepen metacognition, stimulate curiosity/motivation, adapt to goals and level (Jurenka et al. 2024, arXiv 2407.12687; openai.com/index/chatgpt-study-mode). LearnLM's "pedagogical instruction following" (arXiv 2412.16429) is the architecture: a profile compiled into explicit behavioural instructions.

What changes instruction, with evidence:
- Prior knowledge, per domain (expertise reversal, Kalyuga 2007). Strongest variable.
- Goals and stakes: learn vs finish (Anthropic education report: ~47% of student chats are direct answer-seeking).
- Effortful practice: retrieval, spacing, worked examples (Dunlosky 2013; Cepeda 2006; Barbieri 2023).
- Self-efficacy and response to struggle (Richardson et al. 2012).
- Choice supports motivation (Patall 2008) — the basis for honouring preferences.
- Access needs: chunking, explicit structure, TTS-friendly text (Wood 2018 for dyslexia; ADHD evidence is thinner).

What to avoid:
- Style matching (Pashler 2008; Rogowsky 2015/2020). No "visual learner" labels. Choose modality by content (Mayer).
- VARK and Felder-Silverman items (licence forbids reuse). Write original items; IPIP and NCS-6 are safe if a scale is wanted. MSLQ/MAI licensing unconfirmed.
- Trusting self-report alone: people misjudge what helps (Kornell & Bjork 2008; Deslauriers 2019).
- Forced Socratic friction: learners bypass it (Khanmigo RCT, NBER w35620). Hence the dial.
- Optimising for satisfaction: users rate disempowering chats higher (Anthropic 2026), and memory profiles can raise sycophancy (Jain et al., arXiv 2509.12517). Profile holds pedagogy only, plus a stay-honest clause.
- Unguarded answers when the goal is learning (Bastani et al. PNAS 2025: 17% lower exam scores); hints first.

Honest caveat for the README: the benefit of stored learner profiles is unproven. In Google's 2026 Eedi RCT (N=1,179) adding learning history did not beat question context alone, largely because the model did not act on it. So the profile must visibly change behaviour, and we test that.

## 4. Prior art

No project does all four parts. Borrow:
- A/B "which explanation clicks?" probes and behavioural tasks (Lelpoco2/learning-curve, MIT; Lxy-hqu/Adaptive-Learner-Profiler — no licence, ideas only).
- Resume markers, redo, contradiction check, "here's what I captured" confirmation (anthropics/claude-for-legal cold-start-interview, Apache-2.0).
- Capture → queue → human-approved write loop (BayramAnnakov/claude-reflect, MIT).
- Threshold before stable changes; current message outranks profile (Messiah-Leo/teach-profile-skills, MIT).
- Profile layered by rate of change, rendered per platform (jiayuewangjavy/personal-context-spec, MIT).
- SessionStart-hook delivery (anthropics learning-output-style plugin).

## 5. Profile schema (`profile.md`, plain Markdown, user-owned)

Written as imperative instructions to the assistant, each backed by an evidence note.

1. **Always-on** (short): format, density, pacing, tone; honesty clause ("correct me plainly; do not agree to please me").
2. **When I'm learning**
   - Goals and stakes per domain; learn-vs-finish default.
   - Prior knowledge per domain, with "re-check at the start of a new topic; fade scaffolding as I improve".
   - Challenge dial per goal: tell me / guide me / make me work.
   - Step size and load: chunk length, one step at a time, when to pause.
   - Struggle and feedback: how to respond when I'm stuck; feedback tone.
   - Metacognition: recall checks, predict-then-reveal, end-of-topic recap by me.
   - Comfort preferences (labelled as such): e.g. hands-on first, diagrams/illustrations.
   - Access needs (optional).
3. **Evidence log**: what worked / did not, dated.
4. **Changelog**: approved edits.

Rule in every render: the current message outranks the profile.

## 6. Interview

- **Quick start (~5 min, 8–10 questions, one at a time):** behaviour not belief ("last time you learned something hard, what did you do and how did it go?"); goals; domains and level; two A/B probes (same micro-concept explained two ways — which clicked, then a one-question check of which actually stuck); challenge dial with the trade-off explained in two sentences; optional access needs. Ends with "here's what I captured — anything wrong?" and a contradiction check.
- **Deeper modules (optional, later):** confidence calibration (predicted vs actual), delayed retrieval, per-domain depth, hands-on trial.
- Resumable; `redo` supported.

## 7. Outputs

- `profile.md` — source of truth.
- `digest.txt` — ≤1,500 characters, fits ChatGPT free custom instructions and Gemini saved info.
- Full render for Claude account/project instructions and ChatGPT paid (≤5,000 chars).
- `AGENTS.md` / Cursor-rule snippet.
- Plain-language paste steps per platform.
- A single copy-paste interview prompt for assistants with no skill support.

## 8. Improvement loop

Signals: re-asks, "show me instead", corrections, challenge accepted/declined, recall-check results, explicit feedback.

- **Claude Code / Cowork:** SessionStart hook injects `profile.md` from `~/.claude/learning-profile/`. The injected text tells the assistant to append observations to `proposals.md` as they happen; a UserPromptSubmit hook catches explicit phrases. No transcript parsing (format is unstable). When the queue reaches threshold (3+ observations across 2+ sessions for a stable change), SessionStart suggests a tune-up.
- **Everywhere:** `tune-up` skill/prompt reviews the queue (or the current conversation), shows each proposed diff with its evidence for approve / edit / skip, then re-renders outputs. In chat apps the digest carries a line asking the assistant to offer a tune-up periodically; the user re-pastes the new digest.
- Guardrail: proposals must cite outcome evidence (did recall succeed?) where available, not only what felt good.

## 9. Repo layout

```
.claude-plugin/plugin.json, marketplace.json
skills/learn-how-you-learn/SKILL.md      interview, tune-up, render
skills/learn-how-you-learn/references/   questions, schema, evidence notes, per-platform renders
hooks/hooks.json + scripts               SessionStart inject, UserPromptSubmit capture
prompts/portable-interview.md            for non-skill assistants
evals/                                   claude plugin eval cases
README.md, LICENSE (MIT), EVIDENCE.md
```

SKILL.md uses only portable frontmatter (`name`, `description`, `license`) so it loads in Claude chat, Cowork, Claude Code and other Agent Skills clients.

## 10. Evals (`claude plugin eval`, with no-plugin baseline)

- Profile visibly changes an explanation vs baseline.
- Challenge dial honoured at each level; hints-first when set to "make me work".
- Assistant still corrects a wrong user claim with a profile loaded.
- No style labels produced; modality chosen by content.
- Interview resumes, confirms capture, respects skips; digest ≤1,500 chars.
- Tune-up never writes without approval.

## 11. Build phases and model

1. Schema, interview skill, renders, portable prompt — **Opus 5.5** (the product is mostly instructional writing where judgement matters).
2. Hooks, queue, tune-up — Sonnet 5.5 is sufficient.
3. Evals; owner takes the interview as first dogfood; iterate.
4. Package, validate (`claude plugin validate`), publish GitHub marketplace, submit at claude.ai/directory/manage (needs paid plan, public repo; automated scan + human review).

## 12. Open items

- Confirm name, MIT licence, GitHub account/repo.
- Unverified: claude.ai preference character limits; Gemini limits; AGENTS.md support beyond secondary sources; whether Cowork hooks behave identically to Claude Code — test in phase 2.
