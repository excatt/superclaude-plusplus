---
name: sc-help
description: List available framework skills and their functionality
user-invocable: true
---

# SuperClaude++ Skill Reference

(`sc-help`: the bare `/help` is Claude Code's own command.)

The authoritative skill list (names + descriptions) is auto-injected by the
harness every session — enumerate that when the user asks what is available.
This reference only groups the framework's own skills by role. Information
display only — no execution.

## Framework Core (workflow mechanisms)
| Skill | Purpose |
|-------|---------|
| `/confidence-check` | Pre-implementation confidence assessment (Medium+ difficulty) |
| `/verify` | 6-phase verification (build → type → lint → test → security → diff) |
| `/checkpoint` | Git-based restore point before risky operations |
| `/tdd` | RED-GREEN-REFACTOR cycle enforcement |
| `/build-fix` | Resolve build errors with minimal changes |
| `/audit` | Project-specific rule validation |
| `/gap-analysis` | Design-vs-implementation Match Rate (PDCA Check) |
| `/feature-planner` | Phase-based feature planning |
| `/learn` | Extract and save session patterns |
| `/fix-pr` | Collect PR review comments and fix |
| `/config-doctor` | Framework configuration diagnosis |
| `/eval-harness` | Eval-driven development for AI features |

## Review & Critique
`/devils-advocate` (decision challenge) · `/business-panel` (expert panel) ·
`/brainstorm` (requirements discovery) · `/grill-with-docs` (domain model
stress-test) · `/security-audit` · `/react-best-practices` ·
`/python-best-practices` · `/composition-patterns` · `/web-design-guidelines`

## Design & Frontend
`/ui-ux-pro-max` (design intelligence) · `/impeccable` + 17 sub-commands (`/shape`, `/layout`, `/typeset`, `/colorize`,
`/animate`, `/delight`, `/polish`, `/critique`, `/design-audit`, `/harden`,
`/optimize`, `/clarify`, `/distill`, `/quieter`, `/bolder`, `/adapt`,
`/overdrive`) · `/frontend-design`

## Tooling
`/pytest-runner` · `/uv-package`

Document, design-asset and MCP-builder skills (`docx` `pdf` `pptx` `xlsx`
`skill-creator` `mcp-builder` `theme-factory` `brand-guidelines` `canvas-design`
`algorithmic-art` `internal-comms` `slack-gif-creator` `web-artifacts-builder`) and
browser automation (`claude-in-chrome`, `run`) ship with Claude Code itself as
`anthropic-skills:*` / built-ins — v3.4 removed the vendored copies.

## Removed in v3.0
Generic topic guides (architecture, caching, docker, GraphQL, naming, ...) and
thin command wrappers (analyze, implement, improve, cleanup, ...) were removed
— the model handles these natively. Ask directly instead of looking for a
skill.
