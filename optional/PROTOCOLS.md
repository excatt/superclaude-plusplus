# Session Protocols

Learning protocol and where memory lives. Session memos, compaction notes and
project context are the harness's built-in memory now — nothing here duplicates it.

## Memory (built-in)
**Priority**: 🟢

| Need | Mechanism |
|------|-----------|
| Facts about the user, project, feedback, references | Auto memory: `~/.claude/projects/<slug>/memory/<name>.md` (frontmatter `type: user | feedback | project | reference`), indexed by `MEMORY.md`. `/memory` views it |
| What the last session did | `memory/last-session.md`, written by the `session-summary.py` Stop hook into the same directory |
| Team rules | `./CLAUDE.md`, `.claude/rules/` |
| Personal project rules | `./CLAUDE.local.md` |
| Context lost to compaction | The harness summarizes before compacting; durable facts belong in auto memory, not in a notepad |

"기억해", "저장해", "remember this" → write to auto memory (the harness's own
format), never to an ad-hoc file.

## Learning Protocol
**Priority**: 🟢 **Triggers**: After solving complex problems

**Save Criteria** (must meet all):
1. Non-Googleable: Not findable in a 5-minute search
2. Hard-Won: Actual debugging effort involved
3. Actionable: Includes specific files, lines, code
4. Reusable beyond this project — otherwise it is a project memory, not a skill

**Storage**: `~/.claude/skills/<name>/SKILL.md` — a real skill directory, so the
harness lists it next session (a bare `.md` under a shared folder is not discovered).
Frontmatter `source: learn` marks it for `/learn --list`.
**Auto-Suggest**: On error resolution, after 3+ attempts before success, keywords like "해결/찾았다/solved"
