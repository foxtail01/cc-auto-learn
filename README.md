# Claude Code Auto-Learn

Make Claude Code **remember and grow smarter** across sessions and projects.

## The Problem

Claude Code's memory is isolated per project directory. Knowledge gained in Project A is completely forgotten when you switch to Project B. Every session starts from zero.

## The Solution

A **global knowledge base** + **learning protocol** injected into `~/.claude/CLAUDE.md`. Since `CLAUDE.md` loads in every session regardless of working directory, Claude Code will:

1. **Read** accumulated knowledge at session start
2. **Apply** past experience to current tasks
3. **Extract** new learnings at session end
4. **Bridge** knowledge across different projects

## Quick Start

```bash
curl -sL https://raw.githubusercontent.com/foxtail01/claude-auto-learn/main/setup.sh | bash
```

Or clone and run:

```bash
git clone https://github.com/foxtail01/claude-auto-learn.git
bash claude-auto-learn/setup.sh
```

## What It Does

The setup script (safe to run multiple times):

1. Creates `~/.claude/knowledge/` with structured topic files:

```
~/.claude/knowledge/
├── INDEX.md        ← Core index (read every session, <200 lines)
├── patterns.md     ← Code patterns & conventions
├── solutions.md    ← Problem → solution pairs
├── preferences.md  ← Your workflow & style preferences
├── pitfalls.md     ← Gotchas & anti-patterns
└── projects.md     ← Per-project learnings & cross-references
```

2. Appends a **Learning Protocol** to your `~/.claude/CLAUDE.md` that instructs Claude to:
   - Load knowledge before starting work
   - Extract and save learnings after completing work
   - Tag knowledge with confidence scores (`[1x]` → `[2x]` → `[3x]`)
   - Auto-cleanup stale or disproven knowledge
   - Bridge related knowledge across projects

## How It Works

```
Session Start
│  Read INDEX.md + relevant topic files
│
▼
Working ─── Apply past knowledge, avoid known pitfalls
│
▼
Session End
│  Extract: new patterns? solutions? pitfalls? preferences?
│  Write back to knowledge base with [1x] confidence tag
│
▼
Next Session (any project)
   Knowledge is available and applied automatically
```

### Confidence Scoring

| Tag | Meaning |
|-----|---------|
| `[1x]` | Observed once, may be removed if unconfirmed after 30 days |
| `[2x]` | Confirmed twice across sessions |
| `[3x]+` | Established knowledge, high confidence |

### Capacity Control

- `INDEX.md`: < 200 lines (quick-load summary)
- Topic files: < 300 lines each (auto-merged when approaching limit)
- Recent Learnings: FIFO queue of 10 items, oldest graduate to topic files

## Customization

After installation, you can:

- **Edit topic files** directly to seed knowledge (e.g., your preferred tech stack)
- **Adjust the protocol** in `~/.claude/CLAUDE.md` to change learning behavior
- **Add new topic files** and reference them from `INDEX.md`

## Requirements

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) CLI installed
- Bash shell (macOS/Linux native, Windows via Git Bash or WSL)

## Uninstall

```bash
# Remove knowledge base
rm -rf ~/.claude/knowledge/

# Remove Learning Protocol from CLAUDE.md (manually delete the section)
# Look for "## Learning Protocol" in ~/.claude/CLAUDE.md
```

## License

MIT
