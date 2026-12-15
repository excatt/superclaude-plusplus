#!/usr/bin/env bash
# Sync to ~/.claude/ the pieces a Claude Code plugin cannot install.
# Usage: bash scripts/sync-global.sh [--dry-run]
#
# Skills, agents, hook scripts and the function-hooks module are installed by
# the plugin itself (/plugin install superclaude-plusplus --marketplace
# excatt/superclaude-plusplus, or `claude plugin marketplace add <this folder>`
# for a live checkout). This script covers the rest:
#   CLAUDE.md RULES.md PRINCIPLES.md MODES.md CONVENTIONS.md  → ~/.claude/   (a plugin's CLAUDE.md is not loaded)
#   optional/*.md                                             → ~/.claude/optional/
#   .claude/skill-rules.json                                  → ~/.claude/skill-rules.json (skill-matcher fallback)
#   scripts/statusline.sh                                     → ~/.claude/scripts/statusline.sh (statusLine cannot point into a plugin)
#   config/settings.json                                      → ~/.claude/settings.json (MERGE, machine-local keys survive)
# and removes what v3.3 and earlier copied into ~/.claude (skills/, agents/,
# scripts/, settings hooks pointing at ~/.claude/scripts/) so nothing fires twice.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
GLOBAL_DIR="$HOME/.claude"

DRY_RUN=false
[[ "${1:-}" == "--dry-run" ]] && DRY_RUN=true

synced=0
skipped=0
removed=0

sync_file() {
  local src="$1" dst="$2" label="$3"

  if [[ ! -f "$src" ]]; then
    echo "  SKIP  $label (not found in project)"
    skipped=$((skipped + 1))
    return
  fi

  if [[ -f "$dst" ]] && diff -q "$src" "$dst" > /dev/null 2>&1; then
    echo "  OK    $label (already in sync)"
    skipped=$((skipped + 1))
    return
  fi

  if $DRY_RUN; then
    echo "  WOULD $label (project → global)"
  else
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
    echo "  SYNC  $label"
  fi
  synced=$((synced + 1))
}

remove_path() {
  local rel="$1" why="$2"
  [[ -e "$GLOBAL_DIR/$rel" || -L "$GLOBAL_DIR/$rel" ]] || return 0
  if $DRY_RUN; then
    echo "  WOULD-RM  $rel ($why)"
  else
    rm -rf "${GLOBAL_DIR:?}/$rel"
    echo "  RM    $rel ($why)"
  fi
  removed=$((removed + 1))
}

# --- Framework files (always-resident set) ---
echo "=== Framework Files ==="
for file in CLAUDE.md RULES.md PRINCIPLES.md MODES.md CONVENTIONS.md; do
  sync_file "$PROJECT_DIR/$file" "$GLOBAL_DIR/$file" "$file"
done

# --- On-demand references ---
echo ""
echo "=== Optional References ==="
for src in "$PROJECT_DIR"/optional/*.md; do
  file="optional/$(basename "$src")"
  sync_file "$src" "$GLOBAL_DIR/$file" "$file"
done

# --- Skill rules fallback + statusline ---
echo ""
echo "=== Skill Rules / Status Line ==="
sync_file "$PROJECT_DIR/.claude/skill-rules.json" "$GLOBAL_DIR/skill-rules.json" "skill-rules.json"
sync_file "$PROJECT_DIR/scripts/statusline.sh" "$GLOBAL_DIR/scripts/statusline.sh" "scripts/statusline.sh"
$DRY_RUN || chmod +x "$GLOBAL_DIR/scripts/statusline.sh" 2>/dev/null || true

# --- Copies older versions put into ~/.claude (now shipped by the plugin) ---
echo ""
echo "=== Stale Copies (plugin ships these now) ==="
# Hook scripts v3.3 synced into ~/.claude/scripts/ (statusline.sh stays).
for file in auto-format.sh circuit-breaker.sh config-doctor.sh console-log-check.sh \
            convention-check.sh evaluate-session.sh injection-scanner.py lint.sh \
            pre-compact-note.sh session-summary.py skill-matcher.py suggest-compact.sh \
            sync-global.sh todo-continuation.sh type-check.sh post-write-check.sh \
            pre-compact-save.sh checklist.sh; do
  remove_path "scripts/$file" "hook scripts come from the plugin"
done
remove_path "scripts/lib" "hook scripts come from the plugin"
# Agents this repo shipped (v3.0–v3.3).
for file in business-panel-experts codebase-gc deep-research-agent generator harness-worker \
            security-engineer team-implementer team-reviewer validator; do
  remove_path "agents/$file.md" "agents come from the plugin"
done
# Skills this repo shipped (v3.3: 60; v3.4 removed the ones Claude Code bundles).
for name in adapt agent-browser algorithmic-art animate artifacts-builder audit bolder \
            brainstorm brand-guidelines build-fix business-panel canvas-design checkpoint \
            clarify colorize composition-patterns confidence-check config-doctor critique \
            delight design-audit devils-advocate distill docx eval-harness feature-planner \
            fix-pr frontend-design gap-analysis grill-with-docs harden help impeccable \
            internal-comms layout learn mcp-builder note optimize overdrive pdf polish pptx \
            pytest-runner python-best-practices quieter react-best-practices sc-help \
            security-audit shape skill-creator slack-gif-creator tdd theme-factory typeset \
            ui-ux-pro-max uv-package verify web-design-guidelines webapp-testing xlsx \
            document-skills learned; do
  remove_path "skills/$name" "skills come from the plugin"
done
# Root files moved/removed in earlier versions, plus whole-repo copies the v2.0
# installer dropped into ~/.claude (README, CHANGELOG, templates/, root plugin.json …).
for file in FLAGS.md CONTEXTS.md MCP_SERVERS.md KNOWLEDGE.md optional/KNOWLEDGE.md optional/PATTERNS.md \
            optional/CONTEXT_BUDGET.md optional/RESEARCH_CONFIG.md optional/BUSINESS_SYMBOLS.md notepad.md \
            optional/CONTEXTS.md optional/MCP_SERVERS.md optional/MCP_Context7.md optional/MCP_Magic.md \
            optional/MCP_Morphllm.md optional/MCP_Playwright.md optional/MCP_Sequential.md \
            optional/MCP_Serena.md optional/MCP_Tavily.md optional/MODE_Business_Panel.md \
            optional/BUSINESS_PANEL_EXAMPLES.md optional/MODE_Task_Management.md \
            plugin.json hooks.json README.md NOTICE.md CHANGELOG.md templates .superclaude-metadata.json \
            statusline.sh statusline.sh.bak statusline.log scripts/statusline.log scripts/__pycache__; do
  remove_path "$file" "removed from framework"
done

# --- Settings.json (merge, not overwrite) ---
#
# The global file legitimately carries machine-local keys the project does not
# define (model, notification toggles, permission prompts, other plugins'
# hooks). A plain copy would delete them.
#
# Merge rule: per TOP-LEVEL key — project wins where it defines a key,
# global-only keys are preserved. Nested policies:
#   permissions.allow / .deny   → union (global entries kept)
#   permissions.defaultMode     → global wins (per-machine preference)
#   extraKnownMarketplaces,
#   enabledPlugins, env         → dict union, project wins on shared keys
#   hooks                       → global kept, MINUS the v3.3 framework entries
#                                 (known script names under ~/.claude/scripts/,
#                                 the echo banners, the Two-Stage prompt hook);
#                                 the plugin's hooks.json provides them now
#   statusLine                  → project replaces (framework-owned)
echo ""
echo "=== Settings.json ==="
SETTINGS_SRC="$PROJECT_DIR/config/settings.json"
SETTINGS_DST="$GLOBAL_DIR/settings.json"

if [[ -f "$SETTINGS_SRC" ]]; then
  set +e
  python3 - "$SETTINGS_SRC" "$SETTINGS_DST" "$HOME" "$DRY_RUN" <<'PY'
import copy, json, os, pathlib, sys

src, dst, home, dry_run = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4] == "true"

try:
    project = json.loads(pathlib.Path(src).read_text().replace("~/", home + "/"))
except json.JSONDecodeError as exc:
    print(f"  ERROR settings.json (project file is not valid JSON: {exc})")
    sys.exit(2)

existing = {}
if os.path.isfile(dst):
    try:
        existing = json.loads(pathlib.Path(dst).read_text())
    except json.JSONDecodeError as exc:
        print(f"  ERROR settings.json (global file is not valid JSON: {exc})")
        print("        Refusing to overwrite — fix or move the global file, then re-run.")
        sys.exit(2)

def merge_permissions(proj, glob):
    out = dict(glob)
    out.update(proj)
    for key in ("allow", "deny"):
        if key in proj or key in glob:
            seen, union = set(), []
            for item in list(proj.get(key, [])) + list(glob.get(key, [])):
                if item not in seen:
                    seen.add(item)
                    union.append(item)
            out[key] = union
    if "defaultMode" in glob:
        out["defaultMode"] = glob["defaultMode"]
    return out

def merge_dict_union(proj, glob):
    out = dict(glob)
    out.update(proj)
    return out

NESTED_POLICY = {
    "permissions": merge_permissions,
    "extraKnownMarketplaces": merge_dict_union,
    "enabledPlugins": merge_dict_union,
    "env": merge_dict_union,
}

merged = dict(project)
for key, policy in NESTED_POLICY.items():
    if key in project and isinstance(project[key], dict) and isinstance(existing.get(key), dict):
        merged[key] = policy(project[key], existing[key])
preserved = [k for k in existing if k not in project]
for key in preserved:
    merged[key] = copy.deepcopy(existing[key])   # never alias: the hook filter below mutates

# v3.3 installed framework hooks as settings hooks pointing at ~/.claude/scripts/.
# The plugin's hooks.json ships them now; leaving them would fire every hook twice.
# Only the scripts this framework itself used to install are removed; a user's
# own ~/.claude/scripts/<something>.sh hook is left alone.
V33_FRAMEWORK_SCRIPTS = (
    "auto-format.sh", "circuit-breaker.sh", "console-log-check.sh", "convention-check.sh",
    "evaluate-session.sh", "injection-scanner.py", "pre-compact-note.sh", "session-summary.py",
    "skill-matcher.py", "suggest-compact.sh", "todo-continuation.sh", "type-check.sh",
    "post-write-check.sh", "pre-compact-save.sh", "checklist.sh",
)
V33_ECHO_PREFIXES = ("echo '📋 서브에이전트", "echo '⚠️ .env", "echo '🔧 설정", "echo 'SuperClaude++ v")

def is_v33_framework_hook(h):
    cmd = str(h.get("command", ""))
    if any(f"/.claude/scripts/{name}" in cmd for name in V33_FRAMEWORK_SCRIPTS):
        return True
    if cmd.startswith(V33_ECHO_PREFIXES):
        return True
    return h.get("type") == "prompt" and "Two-Stage Review" in str(h.get("prompt", ""))

dropped_hooks = 0
hooks = merged.get("hooks")
if isinstance(hooks, dict):
    for event in list(hooks):
        groups = []
        for group in hooks[event]:
            kept = [h for h in group.get("hooks", []) if not is_v33_framework_hook(h)]
            dropped_hooks += len(group.get("hooks", [])) - len(kept)
            if kept:
                groups.append({**group, "hooks": kept})
        if groups:
            hooks[event] = groups
        else:
            del hooks[event]
    if not hooks:
        del merged["hooks"]
# Plugins this repo no longer declares (context7 dropped in v3.4).
for plugin in ("context7@claude-plugins-official",):
    if plugin in merged.get("enabledPlugins", {}) and plugin not in project.get("enabledPlugins", {}):
        del merged["enabledPlugins"][plugin]
        print(f"  RM    enabledPlugins.{plugin} (no longer declared by the framework)")

def canon(value):
    return json.dumps(value, sort_keys=True)

added = [k for k in project if k not in existing]
replaced = [k for k in project if k in existing and canon(existing[k]) != canon(merged[k])]

if existing == merged:
    print("  OK    settings.json (already in sync)")
    sys.exit(0)

verb = "WOULD" if dry_run else "SYNC "
print(f"  {verb} settings.json (~ expanded to {home})")
if added:
    print(f"        + added    : {', '.join(added)}")
if replaced:
    print(f"        ~ replaced : {', '.join(replaced)}")
if dropped_hooks:
    print(f"        - hooks    : {dropped_hooks} v3.3 entries under ~/.claude/scripts/ removed (plugin provides them)")
if preserved:
    print(f"        = preserved: {', '.join(preserved)} (global-only, not in project)")

if not dry_run:
    pathlib.Path(dst).write_text(json.dumps(merged, indent=2, ensure_ascii=False) + "\n")

sys.exit(10)
PY
  settings_status=$?
  set -e
  case $settings_status in
    0)  skipped=$((skipped + 1)) ;;
    10) synced=$((synced + 1)) ;;
    *)  skipped=$((skipped + 1)) ;;
  esac
else
  echo "  SKIP  settings.json (not found in project)"
  skipped=$((skipped + 1))
fi

echo ""
if $DRY_RUN; then
  echo "Dry run: $synced file(s) would be synced, $removed removed, $skipped skipped"
else
  echo "Done: $synced file(s) synced, $removed removed, $skipped already up-to-date"
fi
echo ""
echo "Plugin side (skills, agents, hooks, mod): /plugin install superclaude-plusplus --marketplace excatt/superclaude-plusplus"
echo "  or, for this checkout:  claude plugin marketplace add $PROJECT_DIR && /plugin install superclaude-plusplus@superclaude-plusplus"
