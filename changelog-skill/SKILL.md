# SKILL.md — Changelog Generator

## Description
Generate a structured CHANGELOG.md from git history following [Keep a Changelog](https://keepachangelog.com/) format. Auto-categorizes commits into Added, Fixed, Changed, and Removed sections using conventional commit prefixes with intelligent keyword fallback.

## Usage
Trigger this skill by typing `/generate-changelog` or running `bash changelog.sh [--since <tag>] [--output <file>]`.

## Instructions
1. Run `bash changelog.sh` in the project root
2. The script auto-detects the last git tag and collects commits since then
3. If no tags exist, falls back to last 50 commits
4. Commits are categorized by prefix:
   - `feat:` / `add:` / `ADDED:` → **Added**
   - `fix:` / `bug:` / `FIXED:` → **Fixed**
   - `refactor:` / `perf:` / `style:` / `CHANGED:` → **Changed**
   - `remove:` / `drop:` / `delete:` / `REMOVED:` → **Removed**
5. Output is written to `CHANGELOG.md` in Keep a Changelog format

## Options
| Flag | Description |
|------|-------------|
| `--since <tag>` | Generate from specific tag (default: last tag) |
| `--output <file>` | Write to custom file (default: `CHANGELOG.md`) |

## Example
```bash
# Generate changelog since v1.0.0
bash changelog.sh --since v1.0.0

# Generate to custom file
bash changelog.sh --output docs/CHANGELOG.md
```

## Dependencies
- `git` (required)
- Bash 4.0+
- No Python/Node.js needed — runs on any Unix-like system
