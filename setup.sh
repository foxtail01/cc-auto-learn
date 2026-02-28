#!/usr/bin/env bash
# Claude Code Autonomous Learning System - One-click Setup
# Usage: bash setup-learning.sh
# Or:    curl -sL <your-gist-raw-url> | bash

set -e

CLAUDE_DIR="$HOME/.claude"
KNOWLEDGE_DIR="$CLAUDE_DIR/knowledge"
CLAUDE_MD="$CLAUDE_DIR/CLAUDE.md"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}=== Claude Code Autonomous Learning System ===${NC}"
echo ""

# 1. Create knowledge directory
mkdir -p "$KNOWLEDGE_DIR"
echo -e "${GREEN}[OK]${NC} Created $KNOWLEDGE_DIR"

# 2. Create INDEX.md (core index, read every session)
cat > "$KNOWLEDGE_DIR/INDEX.md" << 'EOF'
# Global Knowledge Index
> Auto-maintained by Claude Code Learning Protocol.

## Quick Reference

### User Profile
<!-- Auto-populated: your env, tools, preferences -->

### Active Projects
<!-- Format: [project-path] | tech-stack | status | key-notes -->

### Top Patterns (→ details in topic files)
<!-- Auto-populated as patterns emerge -->

### Recent Learnings (FIFO, max 10)
<!-- Newest first. Graduated items move to topic files. -->

---
*Topic files: [patterns](patterns.md) | [solutions](solutions.md) | [preferences](preferences.md) | [pitfalls](pitfalls.md) | [projects](projects.md)*
EOF
echo -e "${GREEN}[OK]${NC} Created INDEX.md"

# 3. Create topic files
cat > "$KNOWLEDGE_DIR/patterns.md" << 'EOF'
# Code Patterns & Conventions
> Confirmed patterns observed across multiple sessions.

<!-- Format:
## [Pattern Name]
- **Context**: when this applies
- **Pattern**: the actual pattern/convention
- **Confidence**: [1x] / [2x] / [3x]
-->
EOF

cat > "$KNOWLEDGE_DIR/solutions.md" << 'EOF'
# Problem → Solution Pairs
> Reusable solutions to problems encountered across projects.

<!-- Format:
## [Problem Title]
- **Symptom**: what went wrong
- **Root Cause**: why
- **Solution**: how to fix
-->
EOF

cat > "$KNOWLEDGE_DIR/preferences.md" << 'EOF'
# User Preferences
> Workflow, tools, communication, and code style preferences.
<!-- Auto-populated as Claude learns your style -->
EOF

cat > "$KNOWLEDGE_DIR/pitfalls.md" << 'EOF'
# Pitfalls & Gotchas
> Things that went wrong and how to avoid them.

<!-- Format:
## [Pitfall Title]
- **What happened**: description
- **Avoid by**: prevention strategy
-->
EOF

cat > "$KNOWLEDGE_DIR/projects.md" << 'EOF'
# Project Index
> Cross-project knowledge and per-project key learnings.

<!-- Format:
## [Project Name]
- **Path**: directory path
- **Stack**: technologies used
- **Key Learnings**: what applies elsewhere
-->
EOF
echo -e "${GREEN}[OK]${NC} Created topic files (patterns/solutions/preferences/pitfalls/projects)"

# 4. Append Learning Protocol to CLAUDE.md (skip if already exists)
if [ -f "$CLAUDE_MD" ] && grep -q "Learning Protocol" "$CLAUDE_MD"; then
    echo -e "${YELLOW}[SKIP]${NC} Learning Protocol already exists in CLAUDE.md"
else
    # Create CLAUDE.md if it doesn't exist
    touch "$CLAUDE_MD"

    cat >> "$CLAUDE_MD" << 'PROTOCOL'

--------

## Learning Protocol（自主学习协议）

You have a **cross-project global knowledge base** at `~/.claude/knowledge/`.
Regardless of working directory, you **MUST** follow this protocol:

### 1. Session Start: Load Knowledge

Before your **first substantial task** in each session (coding, debugging, architecture), you **MUST**:
- Read `~/.claude/knowledge/INDEX.md` (core index)
- Read relevant topic files based on task type (patterns/solutions/pitfalls/projects)
- Apply existing knowledge to avoid repeating past mistakes

### 2. Session End: Extract & Write Knowledge

After completing **substantial work** (coding, debugging, architecture decisions) in a session, before your final response, you **MUST** perform these learning actions:

**Extraction dimensions** (check each, record if applicable, skip if not):
- **New pattern**: reusable code pattern or convention → write to `patterns.md`
- **New solution**: solved a representative problem → write to `solutions.md`
- **New preference**: user expressed tool/style/workflow preference → write to `preferences.md`
- **New pitfall**: hit a gotcha or anti-pattern → write to `pitfalls.md`
- **Project knowledge**: gained new architectural understanding → write to `projects.md`

**Write rules**:
- Update `INDEX.md` "Recent Learnings" list (FIFO, max 10 items; overflow graduates to topic files)
- If knowledge duplicates an existing entry, **merge-update** instead of creating new
- Each entry must be concise (1-3 lines) with a date tag
- Capacity control: INDEX.md < 200 lines, each topic file < 300 lines
- When a topic file nears its limit, merge similar entries and remove outdated content

### 3. Confidence Management

- First observation: tag as `[1x]`
- Confirmed again: upgrade to `[2x]`, `[3x]`...
- Disproven knowledge: delete immediately or mark correction
- `[1x]` knowledge unconfirmed for 30+ days: consider removing during next cleanup

### 4. Cross-Project Bridging

When a problem/pattern in Project A relates to Project B:
- Create cross-references in `projects.md`
- Proactively remind the user: "We encountered a similar issue in Project X, the solution was..."

### 5. Periodic Cleanup (roughly every 10 sessions)

When the knowledge base feels bloated or stale:
- Merge similar entries
- Delete disproven or outdated content
- Promote high-frequency knowledge to INDEX.md
- Demote or archive low-frequency knowledge
PROTOCOL
    echo -e "${GREEN}[OK]${NC} Appended Learning Protocol to $CLAUDE_MD"
fi

echo ""
echo -e "${GREEN}=== Setup Complete ===${NC}"
echo ""
echo "Knowledge base: $KNOWLEDGE_DIR"
echo "Protocol in:    $CLAUDE_MD"
echo ""
echo "From now on, Claude Code will automatically:"
echo "  1. Read your knowledge base at session start"
echo "  2. Learn from each session and write back insights"
echo "  3. Bridge knowledge across different projects"
echo "  4. Self-maintain with confidence scores and cleanup"
echo ""
echo "View your knowledge anytime:  ls ~/.claude/knowledge/"
echo "Edit manually if needed:      code ~/.claude/knowledge/"
