#!/usr/bin/env bash
# qc-hero.sh - cross-lab visual-QA judge for the studio LP hero.
#
#   ./qc-hero.sh <screenshot.png>
#
# Drives the Google Antigravity CLI headless (-p) on "Gemini 3.1 Pro (High)" -
# the rival-lab flagship, judging Fable 5's build from inside Antigravity. The
# Antigravity CLI self-authenticates; NO API keys are read or handled here.
# Prints a JSON verdict {pass, score, axes, top_fix, notes}.
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SHOT_IN="${1:?usage: qc-hero.sh <screenshot.png>}"
RUBRIC="$DIR/RUBRIC-hero.md"
MODEL="${QC_MODEL:-Gemini 3.1 Pro (High)}"

[[ -f "$SHOT_IN" ]] || { echo "screenshot not found: $SHOT_IN" >&2; exit 1; }
SHOT="$(cd "$(dirname "$SHOT_IN")" && pwd)/$(basename "$SHOT_IN")"

export PATH="$HOME/.local/bin:$PATH"

PROMPT="View the image file at this path: ${SHOT}

You are a ruthless senior design reviewer. Judge that screenshot of a landing-page hero strictly against the rubric below. Be specific and critical; do not flatter. Return ONLY minified JSON, no prose:
{\"pass\":bool,\"score\":0-100,\"axes\":{...},\"top_fix\":\"single highest-impact change\",\"notes\":[\"...\"]}

RUBRIC:
$(cat "$RUBRIC")"

# --prompt / --print / -p are the SAME flag; pass it exactly once.
antigravity \
  --model "$MODEL" \
  --add-dir "$(dirname "$SHOT")" \
  --dangerously-skip-permissions \
  --prompt "$PROMPT"
