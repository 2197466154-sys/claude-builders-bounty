#!/usr/bin/env bash
# CHANGELOG Generator Skill for Claude Code
# Usage: bash changelog.sh [--since <tag>] [--output <file>]
set -euo pipefail

OUTPUT="CHANGELOG.md"
SINCE_TAG=""

# Parse flags
while [[ $# -gt 0 ]]; do
  case "$1" in
    --since) SINCE_TAG="$2"; shift 2 ;;
    --output) OUTPUT="$2"; shift 2 ;;
    *) SINCE_TAG="$1"; shift ;;  # positional = since tag
  esac
done

# Auto-detect last tag if not specified
if [ -z "$SINCE_TAG" ]; then
  SINCE_TAG=$(git describe --tags --abbrev=0 2>/dev/null || echo '')
fi

echo "# Changelog" > "$OUTPUT"
echo "" >> "$OUTPUT"
echo "## [Unreleased]" >> "$OUTPUT"
echo "" >> "$OUTPUT"

if [ -n "$SINCE_TAG" ]; then
  RANGE="${SINCE_TAG}..HEAD"
else
  RANGE="HEAD~50..HEAD"
fi

# Added
ADDED=$(git log "$RANGE" --oneline --grep="^feat\|^add\|^ADDED\|^FEAT" -i 2>/dev/null || true)
if [ -n "$ADDED" ]; then
  echo "### Added" >> "$OUTPUT"
  echo "$ADDED" | while read -r line; do echo "- ${line#* }" >> "$OUTPUT"; done
  echo "" >> "$OUTPUT"
fi

# Fixed
FIXED=$(git log "$RANGE" --oneline --grep="^fix\|^bug\|^FIXED\|^FIX" -i 2>/dev/null || true)
if [ -n "$FIXED" ]; then
  echo "### Fixed" >> "$OUTPUT"
  echo "$FIXED" | while read -r line; do echo "- ${line#* }" >> "$OUTPUT"; done
  echo "" >> "$OUTPUT"
fi

# Changed
CHANGED=$(git log "$RANGE" --oneline --grep="^refactor\|^perf\|^style\|^CHANGED\|^docs\|^ci\|^test\|^chore\|^build" -i 2>/dev/null || true)
if [ -n "$CHANGED" ]; then
  echo "### Changed" >> "$OUTPUT"
  echo "$CHANGED" | while read -r line; do echo "- ${line#* }" >> "$OUTPUT"; done
  echo "" >> "$OUTPUT"
fi

# Removed
REMOVED=$(git log "$RANGE" --oneline --grep="^remove\|^drop\|^delete\|^REMOVED\|^revert" -i 2>/dev/null || true)
if [ -n "$REMOVED" ]; then
  echo "### Removed" >> "$OUTPUT"
  echo "$REMOVED" | while read -r line; do echo "- ${line#* }" >> "$OUTPUT"; done
  echo "" >> "$OUTPUT"
fi

echo "✅ CHANGELOG generated: $OUTPUT"
