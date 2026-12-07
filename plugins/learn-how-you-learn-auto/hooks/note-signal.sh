#!/bin/sh
# Learn How You Learn: when a message contains a clear teaching signal, note the
# KIND of signal and the date in observations.md. The message itself is never
# stored, and this script prints nothing, so it adds nothing to the conversation.
# Switch off: create an empty file named "hooks-off" in the profile folder.

DIR="${LHYL_PROFILE_DIR:-$HOME/.claude/learning-profile}"
# For this plugin's own tests only: use a fixture profile shipped in evals/fixtures/.
if [ -n "$EVAL_LHYL_FIXTURE" ] && [ -n "$CLAUDE_PLUGIN_ROOT" ]; then
  DIR="$CLAUDE_PLUGIN_ROOT/evals/fixtures/$EVAL_LHYL_FIXTURE"
fi
[ -f "$DIR/hooks-off" ] && exit 0
[ -f "$DIR/profile.md" ] || exit 0
[ -z "$EVAL_LHYL_FIXTURE" ] || exit 0

INPUT=$(cat 2>/dev/null)
# Long messages are usually pasted material or task briefs, not remarks about teaching.
[ "${#INPUT}" -le 1200 ] || exit 0

has() { printf '%s' "$INPUT" | grep -Eiq "$1"; }

AREA=""; TEXT=""
if has "explain (it|that|this) (differently|another way|again)|(another|a different) way|rephrase|reframe|i (still )?don.?t (get|understand)|still (confused|lost)|lost me"; then
  AREA="reframe"; TEXT="Asked for it to be explained another way."
elif has "too long|shorter|too wordy|too much (text|detail)|tl;? ?dr|be brief"; then
  AREA="length"; TEXT="Said the reply was too long or asked for a shorter one."
elif has "slow down|too fast|one (step|thing) at a time|smaller (steps|chunks)"; then
  AREA="step-size"; TEXT="Asked to slow down or for smaller steps."
elif has "just tell me|just give me the answer"; then
  AREA="challenge"; TEXT="Asked to be given the answer directly."
elif has "let me try|don.?t tell me|give me a hint|no spoilers"; then
  AREA="challenge"; TEXT="Asked to try it first or for a hint only."
elif has "use bullets|bullet points|as a (diagram|table|picture)|show me (a|an) (example|diagram|picture)|(an|some) analogy"; then
  AREA="format"; TEXT="Asked for a different layout or kind of explanation."
elif has "that (clicked|helped)|now i get it|makes sense now|got it now"; then
  AREA="other"; TEXT="Said the explanation worked."
fi
[ -n "$AREA" ] || exit 0

SID=$(printf '%s' "$INPUT" | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1 | cut -c1-8)
[ -n "$SID" ] || SID="$(date +%m%d)x"
OBS="$DIR/observations.md"

# At most four automatic notes a session, so one chatty session can't flood the queue.
if [ -f "$OBS" ]; then
  COUNT=$(grep -c "| s:$SID | signal | .* | Auto: " "$OBS" 2>/dev/null)
  [ "${COUNT:-0}" -lt 4 ] || exit 0
fi

printf -- '- [ ] %s | s:%s | signal | %s | Auto: %s\n' "$(date +%Y-%m-%d)" "$SID" "$AREA" "$TEXT" >> "$OBS" 2>/dev/null
exit 0
