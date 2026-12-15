# SuperClaude Framework Flags

Behavioral flags quick reference. See MODES.md for detailed mode descriptions.

---

## Mode Activation

See MODES.md Mode Quick Reference for details.

`--brainstorm` | `--introspect` | `--orchestrate` | `--token-efficient` (`--uc`) | `--harness`

---

## Analysis Depth

Extended thinking is always on (`alwaysThinkingEnabled` in `config/settings.json`),
so these flags no longer buy a token budget. They remain as **intent hints** that
raise the effort the model spends before acting:

| Flag | Hint | Typical use |
|------|------|-------------|
| `--think` | Reason before acting | Medium complexity |
| `--think-hard` | Reason across modules, weigh alternatives | Architecture analysis |
| `--ultrathink` | Exhaustive: enumerate options, pre-mortem each | System redesign |

---

## Output

| Flag | Description |
|------|-------------|
| `--uc`, `--ultracompressed` | Symbol system, token reduction |

---

## Proactive Suggestion

| Flag | Description |
|------|-------------|
| `--suggest-all` | Actively suggest all relevant tools (default) |
| `--suggest-minimal` | Suggest core tools only |
| `--suggest-off`, `--no-suggest` | Disable auto-suggestions |

---

## Model Selection

| Flag | Strength | Use Case |
|------|----------|----------|
| `--model haiku` | Fast response, lightweight | Exploration, simple questions, single file |
| `--model sonnet` | Balanced | Routine implementation, worker agents |
| `--model opus` | Strong reasoning | Deep analysis at lower cost than Fable |
| `--model fable` | Most capable | Architecture, deep research, security review |

Without the flag, work stays on the session's model. Selection guide: MODE_Orchestration.md.

---

## Priority Rules

```
Override: User flags > auto-detection
Depth: --ultrathink > --think-hard > --think
Model: --model flag > auto-selection
```
