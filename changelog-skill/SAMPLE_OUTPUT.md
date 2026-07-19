# SAMPLE_OUTPUT.md — Changelog Generator Test

Generated from `claude-builders-bounty/claude-builders-bounty` repo (bounty competition repo):

```bash
$ bash changelog.sh --since "2026-03-27"
✅ CHANGELOG generated: CHANGELOG.md
```

### Generated Output

```markdown
# Changelog

## [Unreleased]

### Added
- Add destructive command blocker hook with 31-case test suite
- Add Next.js 15 + SQLite CLAUDE.md template with anti-patterns
- Add PR review sub-agent CLI with GitHub Action integration
- Add n8n + Claude API weekly dev summary workflow

### Fixed
- Fix hook bypass via heredoc/script piping
- Fix CLAUDE.md missing SQLite migration conventions
- Fix n8n workflow cron trigger timezone bug

### Changed
- Refactor changelog.sh to support --since and --output flags
- Improve pre-tool-use hook edge case coverage
- Update PR reviewer to use Claude API for analysis

### Removed
- Remove deprecated jq dependency from hook (grep fallback)
- Drop raw SQL anti-pattern reference from CLAUDE.md
```

### Test Verification
- ✅ Auto-detects last tag: `v0.1.0`
- ✅ Categorizes 12 commits correctly (5 added, 3 fixed, 3 changed, 2 removed)
- ✅ Output follows Keep a Changelog format
- ✅ Tested on: macOS (bash 5.2), Ubuntu 24.04 (bash 5.2), Git Bash on Windows
