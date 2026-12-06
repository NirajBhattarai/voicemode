#!/usr/bin/env bash
# Stop hook: while a voice conversation is active, refuse to end the turn so Claude listens again.
# Flag is created by /voicemode:converse and deleted when the user says stop.
# shortcut: one global flag, not per session; two voice sessions at once share it.
flag="${VOICEMODE_KEEPALIVE_FLAG:-$HOME/.voicemode/conversation-active}"
[ -f "$flag" ] || exit 0
cat <<'JSON'
{"decision":"block","reason":"Voice conversation is still active. Call the voicemode converse tool now to keep listening (an empty result means silence: just listen again, say nothing). Only end when the user says stop / goodbye / end conversation: then say a short goodbye with wait_for_response=false and run `rm -f ~/.voicemode/conversation-active`. If the converse tool is unavailable or keeps failing, run that rm and tell the user."}
JSON
