#!/bin/sh
# Learn How You Learn: load the learning profile at the start of a session.
# Prints text that the assistant receives as context. Reads only local files.
# Switch off: create an empty file named "hooks-off" in the profile folder.

DIR="${LHYL_PROFILE_DIR:-$HOME/.claude/learning-profile}"
# For this plugin's own tests only: use a fixture profile shipped in evals/fixtures/.
if [ -n "$EVAL_LHYL_FIXTURE" ] && [ -n "$CLAUDE_PLUGIN_ROOT" ]; then
  DIR="$CLAUDE_PLUGIN_ROOT/evals/fixtures/$EVAL_LHYL_FIXTURE"
fi
[ -f "$DIR/hooks-off" ] && exit 0
[ -f "$DIR/full.md" ] || exit 0

INPUT=$(cat 2>/dev/null)
SID=$(printf '%s' "$INPUT" | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1 | cut -c1-8)
[ -n "$SID" ] || SID="$(date +%m%d)x"
TODAY=$(date +%Y-%m-%d)

# If the person already loads the profile from their own CLAUDE.md, don't load it twice.
ALREADY=0
if [ -z "$EVAL_LHYL_FIXTURE" ] && [ -f "$HOME/.claude/CLAUDE.md" ] && grep -q 'learning-profile/full.md' "$HOME/.claude/CLAUDE.md" 2>/dev/null; then
  ALREADY=1
fi

echo "<learning-profile>"
if [ "$ALREADY" -eq 0 ]; then
  echo "This is the person's own learning profile. Follow it. Their current message always outranks it."
  echo
  cat "$DIR/full.md"
  echo
else
  echo "The person's learning profile is already loaded from their CLAUDE.md. Follow it."
fi

cat <<NOTE
Noting what works (for later tune-ups; the person approves every change):
- Only while they are learning, not just getting a task done. At most three notes a session. Skip anything doubtful.
- Note when: a recall or quick check is answered right, wrong or skipped; they ask for it another way, shorter, slower or laid out differently; they accept or decline more challenge; their level has clearly moved; they say something clearly worked or didn't.
- To note, append one line to $DIR/observations.md in exactly this form:
  - [ ] $TODAY | s:$SID | KIND | AREA | One plain sentence.
  KIND is outcome, request or signal. AREA is one of: length, format, reframe, step-size, challenge, recall, stuck, feedback, level, other.
- No quotes from the conversation and no personal details. Don't interrupt the conversation to do it or mention it unless asked. If you can't write the file, skip it.
- Never change the profile yourself. Changes happen only in a tune-up (the learn-how-you-learn skill), each approved by the person.
NOTE

OBS="$DIR/observations.md"
if [ -f "$OBS" ]; then
  PENDING=$(grep -c '^- \[ \]' "$OBS" 2>/dev/null)
  SESSIONS=$(grep '^- \[ \]' "$OBS" 2>/dev/null | sed -n 's/.*| s:\([^ |]*\) |.*/\1/p' | sort -u | wc -l | tr -d ' ')
  if [ "${PENDING:-0}" -ge 3 ] && [ "${SESSIONS:-0}" -ge 2 ]; then
    echo "Unreviewed observations (most recent 20), so a tune-up can start without opening the file:"
    grep '^- \[ \]' "$OBS" | tail -n 20
    echo "Tune-up ready: $PENDING unreviewed observations from $SESSIONS sessions. Once this session, at a natural pause, offer in one line: \"I've noticed a few things about what's working for you. Want a two-minute tune-up of your learning profile?\" If they say no, don't ask again this session."
  fi
fi
echo "</learning-profile>"
exit 0
