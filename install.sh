#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_SKILL="$SCRIPT_DIR/.agents/skills/smart-job-hunter/SKILL.md"
TARGET_DIR="$HOME/.gemini/config/skills/smart-job-hunter"
TARGET_SKILL="$TARGET_DIR/SKILL.md"

if [ ! -f "$SOURCE_SKILL" ]; then
  echo "Error: Could not find source skill file at $SOURCE_SKILL" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"
cp "$SOURCE_SKILL" "$TARGET_SKILL"

echo ""
echo "Installed smart-job-hunter skill globally to:"
echo "  $TARGET_SKILL"
echo ""
echo "Next steps:"
echo "  1. Open a new Antigravity chat in a Hub window."
echo "  2. Attach your resume (or let it read your Naukri/LinkedIn profile)."
echo '  3. Say: "Use smart-job-hunter with my resume"'
echo "     It will immediately ask which platforms you want (Naukri / Indeed / LinkedIn) and open them to verify login right away."
