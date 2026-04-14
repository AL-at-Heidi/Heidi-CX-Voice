#!/bin/bash
# Quality check hook -- runs at the end of each conversation turn.
# This is a lightweight structural check. Deep compliance review
# is handled by the compliance-reviewer agent via PreToolUse hooks.
#
# Exit 0 = pass, Exit 1 = block with message.

# This script receives the assistant's final output on stdin.
INPUT=$(cat)

ERRORS=""

# Check for "Heidi AI" or "Heidi Health" (brand violation)
if echo "$INPUT" | grep -qiE '\bHeidi (AI|Health)\b'; then
  ERRORS="${ERRORS}\n- Brand violation: found 'Heidi AI' or 'Heidi Health'. Use 'Heidi' only."
fi

# Check for hedging stacks
if echo "$INPUT" | grep -qiE '\b(might|may|possibly)\b.*\b(might|may|possibly)\b'; then
  ERRORS="${ERRORS}\n- Hedging: found stacked 'might/may/possibly'. Be confident or say you're unsure directly."
fi

# Check for "recording" when describing Heidi audio processing
if echo "$INPUT" | grep -qiE '\b(heidi|session|transcri|audio).{0,40}\brecord(ing|ed|s)?\b'; then
  ERRORS="${ERRORS}\n- Terminology: found 'recording' near Heidi/audio context. Use 'session', 'transcription', or 'real-time processing'."
fi

# Check for words-to-avoid
if echo "$INPUT" | grep -qiE '(rest assured|please be patient|our team is aware|due to high volume)'; then
  ERRORS="${ERRORS}\n- Avoid list: found a phrase from the words-to-avoid list."
fi

if [ -n "$ERRORS" ]; then
  echo "Quality check flagged potential issues:${ERRORS}"
  echo ""
  echo "Review and correct before sending to the customer."
  # Exit 0 so we don't hard-block, just surface the warning
  exit 0
fi

exit 0
