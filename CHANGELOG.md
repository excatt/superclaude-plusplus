# Changelog

모든 주요 변경 사항이 이 파일에 기록됩니다.

형식은 [Keep a Changelog](https://keepachangelog.com/ko/1.0.0/)를 따르며,
[Semantic Versioning](https://semver.org/lang/ko/)을 준수합니다.

## [3.6.0] - 2026-12-15

### Changed
- **Impeccable: 벤더링 → upstream 플러그인 참조 선언.** v2.1.1 기반으로 벤더링했던 스킬 18개(`impeccable` `shape` `layout` `typeset` `colorize` `animate` `delight` `polish` `critique` `design-audit` `harden` `optimize` `clarify` `distill` `quieter` `bolder` `adapt` `overdrive`)를 삭제하고 `config/settings.json`에 `pbakaus/impeccable` 마켓플레이스와 `impeccable@impeccable`을 선언. upstream 4.x는 스킬 하나에 하위 명령 24개 구조라 `/polish`는 `/impeccable polish`, `/design-audit`은 `/impeccable audit`이 된다. upstream 플러그인의 훅은 엔진 바이너리를 실행하므로, 마켓플레이스 `ref`를 검토한 커밋 SHA(`skill-v4.13.16`)에 고정했다(NOTICE.md 참고. Claude Code 2.1.324 이상 필요). 스킬 38 → 20, `skill-rules.json` 규칙 19 → 17.
- **`ui-ux-pro-max` 2.2.3 → 2.15.0 재벤더링.** 스택 13 → 22(Angular, Laravel, JavaFX, Three.js, WPF·WinUI 등), `google-fonts`·`gsap` 도메인, `references/` 추가. 스크립트 경로를 `${CLAUDE_PLUGIN_ROOT}/skills/ui-ux-pro-max/`로 맞추고 DESIGN.md 연동 절을 다시 적용. upstream의 테스트·데이터 검증 스크립트와 그 입력 파일 2개는 가져오지 않았다.

### Fixed
- **skill-matcher 오발화 보강** — `<system-reminder>`로 시작하는 자동 알림(백그라운드 보안 리뷰 결과 등)도 건너뛴다. 3.5.0의 수정은 `<task-notification>`·`<agent-message>` 접두어만 다뤘다.

## [3.5.0] - 2026-12-15

로컬 기록(훅 로그 562건, 세션 168개)에서 프레임워크 스킬 실행이 6회뿐이었던 것을 근거로, 쓰이지 않는 것을 덜어냈다.

### Removed
- **MCP 서버 문서·플래그** — `optional/MCP_SERVERS.md`와 서버별 가이드 7개(Context7·Magic·Morphllm·Playwright·Sequential·Serena·Tavily), `--c7` `--seq` `--magic` `--morph` `--serena` `--play` `--tavily` `--all-mcp` `--no-mcp` `--auto-mcp`. 번들하지도 설치돼 있지도 않은 서버의 안내였다. 스킬·에이전트·모드 문서에 흩어진 언급은 내장 도구(WebSearch, WebFetch, LSP 플러그인)로 교체.
- **모델 기본 지식과 겹치는 스킬 5종** — `uv-package` `pytest-runner` `python-best-practices` `build-fix` `sc-help`. 패키지 매니저 규칙은 `RULES.md`·`CONVENTIONS.md`에 그대로 있고, 스킬 목록은 Claude Code의 `/skills`가 보여준다. `skill-rules.json` 규칙 23 → 19.
- **Task Management 모드** — `optional/MODE_Task_Management.md`와 `--task-manage`. 문서 전체가 설치돼 있지 않은 Serena의 `write_memory`/`list_memories` 호출을 전제로 했다. 작업 추적은 하네스 내장 기능이 맡는다.
- **비즈니스 패널** — `business-panel` 스킬, `business-panel-experts` 에이전트, `optional/MODE_Business_Panel.md`, `optional/BUSINESS_PANEL_EXAMPLES.md`.
- **강제 수단 없는 레거시 플래그** — `--delegate` `--concurrency` `--loop` `--iterations` `--validate` `--safe-mode` `--scope` `--focus` `--auto-agent`, 그리고 `--ctx` 상황 모드와 `optional/CONTEXTS.md`. 반복 실행은 내장 `/loop`·`/goal`이 맡는다.

### Fixed
- **skill-matcher 오발화** — `<task-notification>`·`<agent-message>`로 시작하는 하네스 생성 프롬프트에도 규칙이 매칭되어, 기록된 활성화 562건 중 265건이 사용자 요청이 아니었다. 이제 건너뛴다.
- **낡은 출처 표기** — awesome-design-md 브랜드 수(66 → 130+), 이름이 바뀐 upstream 저장소 링크 4개(`affaan-m/ECC`, `multica-ai/andrej-karpathy-skills`, `vudovn/ag-kit`, `vaporif/parry-guard`), `grill-with-docs` 부속 문서의 upstream 경로 이동 주석, NOTICE의 삭제된 `agent-browser` 언급.

### Changed
- `sync-global.sh`가 `~/.claude/optional/`에 남은 위 문서 12개를 정리한다.

## [3.4.1] - 2026-12-03

### Changed
- **리뷰·리서치·보안 에이전트 4종을 `model: opus` → `model: inherit`.** `security-engineer` `deep-research-agent` `business-panel-experts` `team-reviewer`. Fable 티어가 기본 세션 모델이 된 뒤로 `opus` 고정은 "가장 어려운 일"을 세션 모델보다 낮은 티어에 맡기는 지시가 됐다. 워커(`sonnet` 5종, `haiku` 1종)는 그대로.
- **모델 선택 가이드에 Fable 티어 반영.** `optional/MODE_Orchestration.md`의 3단 표(Haiku/Sonnet/Opus)와 "Complex → Opus" 결정 트리를 4단 표와 "Complex → 세션 모델"로 교체. `--think*` → 모델 매핑(FLAGS.md가 이미 노력 수준 힌트라고 정정한 것과 모순)과 근거 없는 권장 비율(30/60/10) 삭제. `optional/FLAGS.md`에 `--model fable` 추가.
- **`config/settings.json`에 `attribution.commit: ""`.** "No Co-Authored-By"를 실제로 강제하는 것은 이 설정이다. v3.4.0의 mod 훅(`attribution.text`)은 Claude Code 내장 플러그인(`cc-plugin-sec-default`)이 체인 위에서 이벤트를 넘겨 버려 2.1.335에서 실행되지 않았고, 커밋 트레일러 지시가 모델에 그대로 도달했다. mod는 도달하는 빌드를 위한 두 번째 층으로 남긴다.
- `scripts/statusline.sh` — 모델명별 컨텍스트 창 표(전 항목 200K, Fable 없음) 제거. 하네스가 주는 `context_window_size`가 없을 때만 쓰는 fallback이라 단일 값으로 축소.
- `optional/MODE_Harness.md` — Agent Teams experimental 서술을 2.1.335 기준으로 재확인.

### Fixed
- **3.4.0 태그 이후 `main`에만 있던 수정이 설치본에 닿지 않던 문제.** `skill-matcher.py` 로그 경로 고정(보안) 2건과 `sync-global.sh` 정리가 버전 변경 없이 커밋돼, 3.4.0을 설치한 머신은 플러그인 업데이트로 받지 못했다. 버전을 올려 배포한다.
- `sync-global.sh`가 `~/.claude/.superclaude-metadata.json`(v2.0 설치 메타데이터, 3.3에서 저장소에서는 삭제)을 정리하지 않던 것.

## [3.4.0] - 2026-10-06

### Changed
- **공식 Claude Code 플러그인 레이아웃으로 전환.** 루트 `plugin.json`(비표준 키 `components`/`configuration`)은 Claude Code가 읽지 않아 README의 `/plugin install github:…` 경로가 동작하지 않았다(`claude plugin details .` → "not found"). `.claude-plugin/plugin.json`(공식 매니페스트)과 `.claude-plugin/marketplace.json`(이 저장소 자체가 단일 플러그인 마켓플레이스, `source: ./`)을 추가하고, 훅을 `config/settings.json`에서 `hooks/hooks.json`으로 옮겨 `${CLAUDE_PLUGIN_ROOT}/scripts/*`로 참조. 설치는 `/plugin install superclaude-plusplus --marketplace excatt/superclaude-plusplus` 또는 체크아웃 폴더를 `claude plugin marketplace add`(폴더에서 직접 읽혀 편집 후 `/reload-plugins`만으로 반영). `claude plugin validate .` 통과.
- **`sync-global.sh` 역할 축소.** 스킬·에이전트·훅 스크립트는 플러그인이 설치하므로 더 이상 복사하지 않는다. 남은 역할은 플러그인이 할 수 없는 것: 상시 로드 `.md` 5개(플러그인의 CLAUDE.md는 프로젝트 컨텍스트로 로드되지 않음), `optional/`, `skill-rules.json` fallback, `statusline.sh`(statusLine은 플러그인 경로를 가리킬 수 없음), `settings.json` 병합. v3.3 이전이 `~/.claude/skills|agents|scripts`에 복사한 사본과 `~/.claude/scripts/`를 가리키는 settings 훅은 플러그인과 두 번 실행되지 않도록 제거한다.
- **첫 mod(function hooks) `hooks/register.ts`.** `attribution.text{kind: commit}` → `{ text: "" }`로 RULES.md의 "No Co-Authored-By"를 프로즈가 아니라 엔진에서 강제(커밋 트레일러가 모델에 도달하기 전에 비워짐). `session.start` → 대화형 세션에 `SuperClaude++ loaded` 토스트(InstructionsLoaded echo 훅 대체). `hooks/register.test.ts` 2건을 `claude plugin test .`가 실행하고 CI에도 추가. `hooks.json`에 `hooks`(셸 훅)와 `modules`(mod) 블록을 함께 두는 구성은 공식 문서에 명시돼 있지 않지만 `claude plugin validate`가 둘 다 인식하고 `claude plugin details`가 훅 4 이벤트를 보고하므로 그대로 채택. 타입은 `/plugin-authoring` 스킬이 쓰는 `claude-code.d.ts`(2.1.290)로 `tsc` 통과. API는 early access라 skill-matcher·circuit-breaker 등 나머지 셸 훅의 mod 전환은 다음 버전으로 미룸.
- **훅 상태 파일을 프로젝트 밖으로.** `skill-matcher.py`가 `<project>/.claude/state/skill-activation.log`를, `circuit-breaker.sh`가 `<cwd>/.claude/state/error-history.log`를 써서 이 프레임워크를 쓰는 모든 저장소에 untracked `.claude/state/`가 생겼다(사용자 머신에서 10개 이상 확인). 둘 다 `~/.claude/state/`로 이동하고 `session_id`로 구분. `settings.log_file`은 제거 — 프로젝트의 `skill-rules.json`은 신뢰할 수 없는 입력이라 로그 경로(파일명 포함)를 고르게 두면 같은 디렉토리의 다른 훅 상태 파일을 덮어쓸 수 있다(보안 리뷰 지적). 로그는 `~/.claude/state/skill-activation.log` 고정. 훅 테스트가 프로젝트 디렉토리에 아무것도 쓰지 않음을 단언.
- **`skill-matcher.py` 규칙 경로.** 플러그인이 `SC_SKILL_RULES`로 자기 사본을 넘기고, 프로젝트 `.claude/skill-rules.json` → `SC_SKILL_RULES` → `~/.claude/skill-rules.json` 순으로 찾는다.
- **자동 활성화 패턴 조임** — "검토해봐… 삭제하고" 한 문장에 `/verify` `/checkpoint` `/python-best-practices`가 동시에 auto 발동했다. `verify`에서 "검토해/확인해줘/체크해", `checkpoint`에서 "삭제/저장해/delete", `confidence-check`에서 "create/build" 제거. `react-/python-best-practices`는 리뷰 동사와 대상 언어(`react|컴포넌트|.tsx` / `python|파이썬|.py`)가 한 프롬프트에 같이 나올 때만 발동.
- `CLAUDE.md` Language 절: 응답 언어는 `config/settings.json`의 `language` 설정이 하네스 수준에서 주입하므로 "ALWAYS respond in Korean" 재진술을 빼고 설정이 다루지 않는 것(코드 주석·기술 용어·fluent-korean)만 남김.
- `optional/FLAGS.md` Analysis Depth: `alwaysThinkingEnabled`가 켜진 뒤로 `--think*`는 토큰 예산이 아니라 노력 수준 힌트. Sequential MCP 전제의 "Enables" 열 제거. `--loop`에 내장 `/loop`·`/goal` 우선 안내.
- `skills/help` → `skills/sc-help` (내장 `/help`와 이름 충돌). `/learn` 저장 위치를 `~/.claude/skills/learned/<name>.md`(하네스가 스킬로 발견하지 않는 평면 파일)에서 `~/.claude/skills/<name>/SKILL.md`로 정정.
- README 전면 갱신(설치 경로, 훅 표, mod, 메모리, 검증, 디렉토리 구조). `plugin.json` description의 "17 hooks"(README는 16)처럼 어긋나던 개수를 config-doctor가 `.claude-plugin/plugin.json`·`marketplace.json` 기준으로 검사.

### Removed
- **Claude Code가 번들하는 스킬 15종 삭제 (60 → 44, `skills/` 3.3MB → 1.1MB).** 2.1.290 세션의 스킬 목록에 `anthropic-skills:docx`처럼 같은 이름이 번들로 올라와 이중 노출되던 `docx` `pdf` `pptx` `xlsx` `skill-creator` `mcp-builder` `theme-factory` `brand-guidelines` `canvas-design` `algorithmic-art` `internal-comms` `slack-gif-creator` `artifacts-builder`(upstream `web-artifacts-builder`), 그리고 내장 `claude-in-chrome`·`run`과 겹치는 `webapp-testing` `agent-browser`. `frontend-design`은 Impeccable 계보의 기준점이라 유지.
- **`/note` 노트패드와 컴팩션 메모 훅.** 하네스 내장 Auto Memory(`~/.claude/projects/<slug>/memory/`, `/memory`)와 컴팩션 요약 보존이 같은 일을 하므로 `skills/note`, `scripts/pre-compact-note.sh`(UserPromptSubmit), `scripts/suggest-compact.sh`(PreToolUse, 도구 호출 50회 카운터), `templates/{notepad,context.template,session.template}.md`, 루트 `notepad.md`(빈 사본), `.claude/context.md`(v3.0 이후 미갱신, 삭제된 규칙을 결정 히스토리로 보유) 삭제. `optional/PROTOCOLS.md`를 내장 메모리 레이아웃 + Learning Protocol로 재작성.
- **stdout이 아무에게도 보이지 않던 echo 훅 4개** `SubagentStop` `FileChanged` `ConfigChange` `InstructionsLoaded` — 이 이벤트들은 평문 stdout을 컨텍스트에 주입하지 않는다(v3.3 감사가 잡은 no-op 훅과 같은 종류). 훅 이벤트 9 → 4, 훅 16 → 10.
- 배포본에 섞여 있던 머신 로컬 값: `permissions.allow`의 `mcp__pencil`(개인 MCP), `enabledPlugins`의 `context7`(미사용). `env.CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS`는 공식 문서상 2.1.290에서도 필수(Agent Teams는 experimental, 기본 off)라 유지. `sync-global.sh`가 글로벌 settings에서도 `context7` 선언을 걷어낸다.
- `optional/CONTEXT_BUDGET.md`(Read 도구 설명이 이미 보장하는 부분 읽기 규칙), `optional/RESEARCH_CONFIG.md`(446줄, 아무 스크립트도 읽지 않는 YAML), `optional/BUSINESS_SYMBOLS.md`(v1 심볼 압축 체계). `optional/` 28 → 25.
- `scripts/statusline.sh`가 렌더마다 `scripts/statusline.log`에 쓰던 로깅 2곳.

### Fixed
- `tests/hooks/run.sh` 27 → 23건(삭제된 훅 4건 제외), `tests/test_skill_matcher.py` 10 → 13건(로그 경로 해석, `SC_SKILL_RULES`, 프로젝트 디렉토리 비오염).

## [3.3.0] - 2026-09-07

### Fixed
- **훅 시스템 전면 정상화 — 문서가 약속한 훅의 상당수가 실제로는 동작하지 않았다.** 2026-09-07 감사에서 확인된 결함과 수정:
  - **PostToolUse 4종(`type-check` `console-log-check` `auto-format` `convention-check`)이 영구 no-op** — 존재하지 않는 `CLAUDE_FILE_PATH` 환경변수에 의존. Claude Code는 이벤트 컨텍스트를 stdin JSON으로만 전달한다. 신규 `scripts/lib/hook-common.sh`(stdin 파싱, `hookSpecificOutput.additionalContext` / `decision:block` 출력, jq→python3 폴백)를 도입하고 4종 모두 이를 사용하도록 재작성. 경고는 stderr가 아니라 `additionalContext`로 Claude에 실제 전달됨.
  - **`todo-continuation.sh`가 의도와 반대로 동작** — "계속 작업"을 뜻하려던 `"continue": false`는 Claude를 정지시키는 신호. Stop 훅 계약인 `{"decision":"block","reason":…}`으로 교체. 또한 `~/.claude/todos/*.json` 전체를 세던 것을 현재 `session_id` 파일로 한정(다른 프로젝트의 미완료 todo가 이 세션 종료를 막던 문제), `stop_hook_active=true`면 재차단하지 않음.
  - **`circuit-breaker.sh`가 절대 발동하지 않음** — 에러 패턴 키로 Stop 이벤트 JSON 전체를 사용해 매번 고유 키가 됨. `last_assistant_message`만 분석하고, 로그에 `session_id`를 포함해 세션 간 누출 차단, 키에서 `|` 제거·200자 제한, 상태 디렉토리를 이벤트의 `cwd` 기준 절대경로로, `stop_hook_active` 가드 추가.
  - **`suggest-compact.sh` 카운터가 증가하지 않음** — 파일명에 `$$`(매 호출 새 PID) 사용으로 항상 1이었고 `/tmp`에 고아 파일 844개 누적. `~/.claude/state/tool-counter-<session_id>`로 교체, 1일 경과 파일 자동 정리.
  - **`grep -c … || echo 0` 패턴이 `0\n0` 생성** — `evaluate-session.sh` 3곳, `pre-compact-note.sh` 1곳에서 숫자 비교·JSON 출력 파손. `count_matches` 헬퍼로 교체.
  - **`evaluate-session.sh` / `session-summary.py`가 존재하지 않는 `CLAUDE_TRANSCRIPT_PATH`에 의존** — 이벤트 JSON의 `transcript_path` 사용. `session-summary.py`의 "머신 전체에서 가장 최근 .jsonl" 폴백(다른 프로젝트 세션을 요약할 수 있고 매 Stop마다 전 transcript stat) 제거.
  - **UserPromptSubmit / PreToolUse 훅 출력 형식 오류** — `{"continue":true,"message":…}`는 계약에 없는 필드라 원시 JSON이 그대로 컨텍스트로 주입됨. `hookSpecificOutput.additionalContext`로 교체.
  - **`settings.json` 훅 `timeout`이 밀리초로 기재** — 필드 단위는 초. `10000`(≈2.8시간) 등을 `10`/`5`/`3`/`2`/`1`초로 정정.
  - **`injection-scanner.py`가 어디에도 연결돼 있지 않았음** — README는 활성 보안 장치로 소개. `PostToolUse` `mcp__.*` matcher에 연결하고, 봉투 전체가 아니라 `tool_response`만 스캔(자기 필드명 오탐 제거), 결과를 `additionalContext`로 출력.
- **`scripts/sync-global.sh`가 훅 스크립트를 설치하지 않았음** — `.md`와 `settings.json`만 복사했으므로 새로 clone한 사용자는 모든 훅이 조용히 실패. `scripts/`(+`lib/`, 실행권한), `agents/`, 이 저장소가 배포하는 `skills/<name>/`(다른 스킬은 불변), `.claude/skill-rules.json` 동기화 추가.
  - `settings.json` 병합에 중첩 정책 추가: `permissions.allow/deny`·`enabledPlugins`·`extraKnownMarketplaces`·`env`는 합집합, `permissions.defaultMode`는 글로벌 유지. 3.1.1의 최상위 키 병합만으로는 `defaultMode: auto`, figma 플러그인 등록 등 머신 로컬 값이 sync마다 지워졌다.
- **statusLine 경로 불일치** — `~/.claude/statusline.sh`(동기화 대상 아님) → `~/.claude/scripts/statusline.sh`. 글로벌에 있던 최신본(단일 jq 호출 최적화, 경량 로깅)을 `scripts/statusline.sh`로 역반영.
- **`skill-matcher.py` 잔여 결함 4건** — ① `file_patterns`가 있는 규칙 5개가 프롬프트 매치 여부와 무관하게 매 프롬프트마다 `os.walk`를 각각 실행 → 프롬프트·조건이 통과한 뒤에만, 호출당 한 번만 순회(`ProjectFiles`). ② `pattern.lstrip("*")`가 `*.tsx`를 `.tsx`로 바꿔 basename 매치가 항상 실패 → `**/` 접두만 제거하고 `/` 유무로 basename/상대경로 매치 분기. ③ `max_auto_per_session`이 로컬 변수로 프롬프트당 집계 → 이벤트의 `session_id`를 로그에 기록하고 세션 누적 auto 수로 상한 적용(suggest는 상한 없음). ④ 활성화 로그 무회전 → 500줄 초과 시 최근 250줄 유지. `tests/test_skill_matcher.py` 10건 추가.
- **스킬 frontmatter 누락 6건** (`algorithmic-art` `artifacts-builder` `brand-guidelines` `canvas-design` `slack-gif-creator` `webapp-testing`) — upstream(anthropics/skills) frontmatter 이식. 이들 스킬이 참조하던 누락 자산(`algorithmic-art/templates/viewer.html`, `artifacts-builder/scripts/{init,bundle}-artifact.sh` + `shadcn-components.tar.gz`, `webapp-testing/scripts/with_server.py`)을 upstream에서 가져옴.

### Changed
- **문서 스킬 평탄화** — `skills/document-skills/{docx,pdf,pptx,xlsx}`(하네스가 발견하지 못하는 중첩 위치)를 `skills/{docx,pdf,pptx,xlsx}`로 이동하고, 이를 가리던 1파일 스텁 `pdf`/`pptx`/`xlsx`(존재하지 않는 `recalc.py` 요구 등) 삭제. `/docx`가 새로 호출 가능. 바이트 단위로 동일했던 `pptx/ooxml`(1.1MB)을 `docx/ooxml`로의 심볼릭 링크로 대체.
- **`/config-doctor`를 실행 가능한 스크립트로** — `scripts/config-doctor.sh`. 에이전트 frontmatter, 스킬 frontmatter, skill-rules 참조·regex, 훅 명령이 가리키는 스크립트의 저장소/설치 존재 여부, `timeout` 단위, `CLAUDE_*` 환경변수 의존, statusLine 경로, plugin.json/CHANGELOG/README/CLAUDE.md 버전·개수 정합, 문서 참조 파일 존재, 심볼릭 링크, `bash -n`/`py_compile`/shellcheck. 에러 시 exit 1 → CI 게이트.
- **README 전면 재작성** (726 → 417줄) — v0.x→v2.0→v3.0 변천사 중심 구조를 "현재 상태 우선"으로 바꿈: 왜 이 프레임워크인가(남긴 것 3종) → 빠른 시작(설치·병합 규칙·플러그인) → 작업 흐름(난이도 분기 다이어그램) → 구성 요소(문서 5·스킬 60·에이전트 9·훅 16을 전부 표로, 훅 표는 스크립트 단위) → 핵심 개념 → 커스터마이즈 → 검증 → 디렉토리 → 요구사항 → 업데이트/삭제 → 버전 히스토리(5행 요약, 상세는 CHANGELOG) → 출처(NOTICE.md를 단일 원천으로 두고 표로 요약). What's New 3개 절과 "참고 출처 (v2.0)" 절은 CHANGELOG/NOTICE로 이관. CI 배지 추가.
- `plugin.json` version `3.2.0 → 3.3.0`; `InstructionsLoaded` 배너 `v2.0`→`v3.3`; CHANGELOG 요약 표에 3.1.0/3.1.1/3.2.0 누락 행 보충.
- `NOTICE.md` — vercel-labs 유래 3종(`react-best-practices` `web-design-guidelines` `composition-patterns`)과 anthropics/skills 유래 문서 스킬 4종 출처 명시.
- **`/learn` 저장 기준 강화** — Anthropic `claude-md-management` 플러그인(`update-guidelines.md`, Apache 2.0)의 "넣을 것 / 넣지 말 것" 기준을 각색해 반영. 게이트 질문("새 세션이 이걸 읽어서 실제로 시간을 아끼는가"), Include에 명령/설정 특이점/모듈 관계/검증된 테스트 접근을, Exclude에 코드에서 자명한 정보·범용 조언·일회성 수정·장황한 설명·CLAUDE.md/RULES.md 중복을 추가. 저장 위치 분기표(learned 스킬 / 프로젝트 CLAUDE.md·CLAUDE.local.md / `/note`)와 Pre-save Checklist 신설. 플러그인 자체는 미채택 — `.claude.local.md`(정식 이름은 `CLAUDE.local.md`) 탐색 오류, `@import` 미인식으로 분할 CLAUDE.md 채점 왜곡, 커맨드 `allowed-tools`와 본문 `find` 불일치, "문서화된 명령을 실제 실행해 검증" 지시의 위험, 아키텍처 20점 가점이 PRINCIPLES.md "Self-documenting Repo"와 충돌.
- **잔존 문서 드리프트 정리** — v1 `/sc:` 명령 네임스페이스 잔재(`/sc:business-panel` `/sc:brainstorm` `/sc:research` `/sc:load` `/sc:save` `/sc:orchestrate`)를 현행 스킬/플래그 표기로 교체. MCP 서버가 **번들되지 않음**을 `MCP_SERVERS.md`·`FLAGS.md`·README·`CONTEXT.md`에 명시하고 미설치 시 폴백 표 추가. 어디서도 참조되지 않던 `optional/` 3종(`BUSINESS_PANEL_EXAMPLES` `BUSINESS_SYMBOLS` `RESEARCH_CONFIG`)과 `templates/` 3종(`context` `session` `notepad`)을 해당 MODE 문서·CLAUDE.md·PROTOCOLS.md·README에서 연결. `CONTEXT.md` Persona 항목에 v3.0 페르소나 에이전트 삭제 반영.
- `.gitignore` — `.claude/settings.local.json`, `.claude/state/`, `.claude/agent-memory/`, `scripts/__pycache__/` 명시(기존에는 글로벌 git ignore에 의존).

### Removed
- `templates/hooks.json`(v1.1 유물), `templates/settings.json`(skill-matcher·circuit-breaker 누락된 드리프트 사본) — 훅 설정 정본은 `config/settings.json` 하나.
- `.superclaude-metadata.json` — v2.0 설치 메타데이터(MCP 서버 8종 "installed" 등), `/config-doctor`가 여기서 "2.0.0"을 읽고 있었음.
- `docs/PLAN-v2.0.md` — 완료된 마이그레이션 계획.
- `scripts/post-write-check.sh`(4종 훅이 stdin을 직접 읽으므로 불필요), `scripts/pre-compact-save.sh`(어디에도 연결되지 않은 스냅샷), `scripts/checklist.sh`(참조 없음).
- `scripts/type-check.sh` PostToolUse 훅 — 매 편집마다 프로젝트 전체 `tsc --noEmit`을 돌리던 훅. `typescript-lsp`/`pyright-lsp` 플러그인이 언어 서버로 같은 정보를 더 정확하고 즉시 제공하므로 제거. `agents/harness-worker.md`의 동일 훅 선언도 제거. 훅 17 → 16.
- `optional/PATTERNS.md` — API 응답 형식·페이지네이션 같은 범용 코드 패턴 모음. 어디서도 참조되지 않았고, v3.0이 삭제한 "모델이 네이티브로 아는 주제 가이드" 기준에 해당. optional/ 29 → 28.

### Added
- **Anthropic 공식 플러그인 4종 참조 선언** — `config/settings.json`에 `claude-plugins-official` 마켓플레이스와 `security-guidance`(상시 보안 리뷰 3계층), `pyright-lsp`, `typescript-lsp`, `context7`(원격 MCP) 활성화 선언. fluent-korean과 같은 참조 선언 방식(코드 미재배포). 291개 중 Anthropic 직접 제작 53개를 검토했고 미채택 사유는 `NOTICE.md`. LSP 2종은 로컬 바이너리(`pyright`, `typescript-language-server`, `typescript`) 설치가 전제.
- `tests/hooks/run.sh` + `tests/hooks/fixtures/*.json` — 실제 Claude Code 이벤트 JSON을 각 훅에 먹여 exit code와 stdout 계약을 검증하는 28개 테스트. `timeout` 없는 macOS에서도 동작.
- `.github/workflows/ci.yml` — shellcheck + `config-doctor.sh` + 훅 테스트.

## [3.2.0] - 2026-08-20

### Added
- **fluent-korean output style 통합 (외부 플러그인 의존성)** — [snflkd/fluent-korean](https://github.com/snflkd/fluent-korean) (MIT)을 프레임워크 기본 output-style로 선언. LLM이 토큰 절약을 위해 한국어를 압축할 때 발생하는 조사 탈락·어미 생략·번역투를 교정하여, `CLAUDE.md` Language 규칙("ALWAYS respond in Korean")의 문체 품질 계층을 담당.
  - **통합 방식은 벤더링이 아니라 참조 선언**: `config/settings.json`에 `extraKnownMarketplaces`(snflkd/fluent-korean) + `enabledPlugins`(`fluent-korean@fluent-korean`) + `outputStyle`(`"fluent-korean"`) 3개 최상위 키만 추가. 실제 플러그인은 Claude Code가 시작 시 업스트림에서 직접 설치하므로 본 저장소는 코드를 재배포하지 않음. 근거: ① 업스트림이 활발해 벤더링 시 업데이트 이탈 ② Build Ladder rung 5(tried-and-true 재사용) ③ output-style은 plugin 마켓플레이스가 공식 배포 경로.
  - 기본값은 `fluent-korean`(코딩 지침 유지 버전). 비코딩 작업용 `fluent-korean-not-coding`도 함께 설치되며 `/output-style`로 전환 가능.
  - output-style 특성상 `sync-global.sh` 배포 후 **새 세션 또는 `/clear`부터 적용**.
- `NOTICE.md`에 fluent-korean 항목 추가 — 참조 선언 방식(코드 미포함)임을 명시.

### Changed
- `CLAUDE.md` Language 섹션에 fluent-korean output style 연동 명시.
- `README.md` — "설치 후" 절에 fluent-korean 자동 설치·적용 안내 추가.
- `plugin.json` — version `3.1.1 → 3.2.0`, keywords에 `fluent-korean`, `output-style` 추가.
- 스킬 **60개 · 에이전트 9개 변동 없음** — 신규 스킬 0개, 신규 훅 0개.

## [3.1.1] - 2026-08-11

### Fixed
- **`scripts/sync-global.sh` — `settings.json`을 덮어쓰기에서 최상위 키 병합으로 변경**. 기존 구현은 프로젝트 `config/settings.json`을 `~/.claude/settings.json`에 통째로 복사해, **글로벌에만 존재하는 머신 로컬 설정을 조용히 삭제**했다. 실제 삭제 대상이던 키: `model`(`claude-fable-5[1m]`), `skipDangerousModePermissionPrompt`, `agentPushNotifEnabled`.
  - **병합 규칙**: 최상위 키 단위로 프로젝트가 정의한 키는 프로젝트가 이기고, 프로젝트에 없는 글로벌 전용 키는 보존.
  - **변경 내역 출력**: `+ added` / `~ replaced` / `= preserved` 3분류로 매 실행 시 무엇이 바뀌는지 표시 — 조용한 변경 제거.
  - **손상된 글로벌 JSON 방어**: 파싱 실패 시 덮어쓰기를 거부하고 종료(기존에는 그대로 밀어버림).
  - **키 순서 결정성**: 프로젝트 키 순서 + 글로벌 전용 키 순으로 고정하여 재실행 시 churn 없음. 비교는 텍스트가 아니라 파싱된 값 기준이라 포매팅 차이로 인한 불필요한 쓰기가 발생하지 않음.
  - 구현은 `python3` 힙독(`scripts/statusline.sh`의 기존 패턴 재사용) — 신규 의존성 없음(`jq` 미사용, `python3`는 `skill-matcher.py` 등으로 이미 필수).
  - **의도적 비목표**: 중첩 병합은 하지 않는다. `permissions.allow` 같은 배열의 병합 의미(합집합 vs 교체)가 모호하므로, 추측하는 대신 교체 사실을 보고하는 쪽을 택했다. 결과적으로 프로젝트에서 삭제한 키는 글로벌에 잔존하므로 수동 정리가 필요하다.

### Verified
- 격리된 가짜 `HOME`에서 6개 시나리오 검증: 글로벌 전용 키 보존 / 공유 키 교체 / `~` 확장 / 멱등성(재실행 시 `already in sync`) / 손상 JSON 덮어쓰기 거부 / 글로벌 파일 부재 시 신규 생성. 실제 `~/.claude/settings.json`은 백업 대비 무변경 확인.

## [3.1.0] - 2026-08-11

### Added
- **`optional/OVERENGINEERING_TRAPS.md` 신규** — Build Ladder의 적용 규칙 3종 + rung 3("네이티브 플랫폼 기능이 있는가") 사례 카탈로그.
  - **적용 규칙 3종** (v3.0 감량 기조에 따라 `PRINCIPLES.md`가 아니라 이쪽에 배치): ① Ordering rule — 래더는 문제를 *이해한 후에* 돈다, rung 0만 코드를 읽지 않고 답할 수 있다 ② Scope limit — 디버깅에는 적용하지 않는다(`transfer()`만 고치고 공유 `_debit()`을 방치해 `withdraw()`가 여전히 초과 인출되는 사례) ③ No compression rung — 래더는 *삭제*를 보상하지 *밀도*를 보상하지 않는다.
  - **사례 카탈로그 5개 영역**: HTML 네이티브(date/color picker, `<details>`, `<dialog>`, `popover`, `<progress>` 등 12항목), CSS 네이티브(scroll-snap, sticky, `@container` 등 8항목), JS stdlib(`Intl.*`, `structuredClone`, `AbortController`, `crypto.randomUUID` 등 11항목), Python stdlib(`argparse`, `dataclasses`, `functools.lru_cache` 등 10항목), 백엔드·인프라 6항목.
  - **역함정 절** — "항상 네이티브를 써라"로 읽히면 rung 3이 rung 0~2보다 강해져 새로운 과설계가 된다. 라이브러리가 정답인 5가지 경우(디자인 시스템 준수 요구, 네이티브를 넘는 a11y 요구, 타깃 브라우저 미지원, 동작이 실제로 다름, 이미 그 의존성 사용 중=rung 4 우선)를 명시.
  - **근거와 한계 절** — 실측 2건(date picker 404→23줄, color picker 287→23줄)만 인용하고 나머지는 일반화임을 밝힘.

### Changed
- **`PRINCIPLES.md` — Search Before Building을 `Build Ladder` 8단(rung 0–7) 표로 재작성**.
  - 기존 gstack 유래 Layer 1/2/3(tried-and-true / new-and-popular / first-principles)를 rung 5/6/7로 편입하고 앞에 rung 0–4 신설: `0. 존재할 필요가 있는가(YAGNI)` → `1. 이미 이 코드베이스에 있는가` → `2. stdlib` → `3. 네이티브 플랫폼 기능` → `4. 이미 설치된 의존성`.
  - **v3.0 상시 로드 감량 기조 준수** — 상주분은 표 + Eureka gate + optional 포인터로 제한(+12줄). 설명 3종은 `optional/`로 분리.
  - Eureka gate는 rung 7 조건으로 유지.
- `CLAUDE.md` On-Demand References에 `OVERENGINEERING_TRAPS.md` 등록.
- `NOTICE.md`에 **Ponytail 항목 추가** — 차용 2건, **제외 5건과 그 사유**, 인용 시 필수 캐비엇.
- `README.md` — Core Framework 표의 PRINCIPLES.md 설명 갱신, Inspirations에 ponytail 추가, gstack 항목에 Build Ladder 확장 표기, `optional/` 28→29개, What's New in v3.1 신설.
- `plugin.json` — version `3.0.0 → 3.1.0`, description에 Build Ladder 명시, keywords에 `build-ladder`, `yagni` 추가.
- 스킬 **60개 · 에이전트 9개 변동 없음** — 신규 스킬 0개, 신규 훅 0개.

### Rationale
- [ponytail](https://github.com/DietrichGebert/ponytail)(MIT)을 `/devils-advocate`로 검토한 결과 **플러그인 통째 설치는 기각**하고 개념 2건만 흡수했다. 기각 사유:
  - **훅 이중화** — ponytail의 11개 훅(특히 매 프롬프트 주입하는 `ponytail-instructions.js`)이 `skill-matcher.py` · `circuit-breaker.sh`와 실행 순서가 정의되지 않고, 상시 로드를 8,994→3,023 단어로 줄인 v3.0 직후에 매 프롬프트 주입을 되돌리는 것은 방향 역행이다.
  - **항시 주입 × 증상 패치 편향** — 원본 이슈 #245가 보고한 misplaced laziness("patch the nearest symptom instead of tracing end to end")는 root-cause-first 디버깅과 충돌한다. v3.0은 root-cause-first를 하네스 보장 항목으로 보고 규칙에서 삭제했으므로, 규칙을 되살리는 대신 **Build Ladder 쪽에 scope limit을 박아 넣는 방식**을 택했다. 저자의 수정은 Sonnet 4.6/Opus 4.8에서 1/6→6/6이지만 Haiku 4.5에서는 0~2/6으로 모델 의존적이다.
  - **`ponytail:` 부채 마커** — 상환 강제 장치 없는 원장은 접두어만 바뀐 TODO다.
  - **스킬 중복** — v3.0이 스킬을 139→60으로 감축한 직후에 `/ponytail-review`·`/ponytail-audit` 등 6개를 추가하는 것은 `/distill`·`/audit`·`codebase-gc`와 중복이며 `skill-matcher.py` 오발화만 늘린다.
- **벤치마크 수치는 채택하지 않았다.** "54% less code / 20% cheaper / 27% faster"는 저자 자체 벤치마크(Haiku 4.5 단일 모델, 태스크당 n=4, 표준편차·신뢰구간 미보고, timeout 데이터 손실 4건)이고, 12개 태스크 중 date/color picker 2건이 평균을 지배하며, 백엔드 태스크는 전 arm이 17–44줄로 수렴해 이득이 없다. 저자 본인도 *"Bigger models may close the over-build gap ... or widen it"* 이라 유보했다.
- **원칙이 아니라 사례가 행동을 바꾼다.** "YAGNI를 지켜라"는 이미 모두 알고 있고 그럼에도 date picker를 400줄로 만든다. 바뀌는 건 "이건 `<input type="date">`다"라는 구체적 대응 관계를 알 때다. 따라서 카탈로그는 원칙 문서가 아니라 점검 목록으로 설계했다.
- **역함정 절이 핵심 안전장치다.** 카탈로그가 "네이티브 강제"로 읽히면 디자인 시스템 요구·a11y 요구·브라우저 지원을 무시하는 새 실패 모드를 만든다. 라이브러리를 *고르는* 것은 정상이고 고르지 않고 *미끄러져 들어가는* 것이 함정이라는 구분을 명시했다.

### Attribution
- 착안 출처: https://github.com/DietrichGebert/ponytail (MIT License)
- **코드 미포함** — 원본의 `skills/`, `hooks/`, `commands/` 중 복제한 파일 없음. 개념 차용만이므로 MIT 고지 의무는 발생하지 않으나 SC++ 출처 추적 관례에 따라 기록.
- 출처 추적 위치: 루트 `NOTICE.md`(차용/제외 상세), `optional/OVERENGINEERING_TRAPS.md` "근거와 한계" 절, 본 CHANGELOG 항목, `README.md` Inspirations & Integrations.

## [3.0.0] - 2026-07-31

### 철학
Claude 5 세대(Fable/Opus 5)의 하네스·모델 내재화 행동과 중복되는 규칙을
제거하는 "harness-aware slim" 릴리스. 상시 로드 @import 8,994 → 3,023 단어,
스킬 139 → 60, 에이전트 23 → 9, 저장소 전체 -24,000줄. 남는 것은
(1) 모델이 추론할 수 없는 사실, (2) 하네스 기본값 오버라이드,
(3) 결정적 기계 장치(훅)뿐.

### Fixed
- **`skill-matcher.py` 오탐 3종 수정**
  1. stdin 페이로드를 JSON 파싱 없이 통째로 매칭해 `transcript_path`의
     "projects"가 `PR` 패턴과 매치, `/verify`가 모든 메시지에 오발동하던
     버그. 이제 `prompt` 필드만 매칭.
  2. 일반 ASCII 리터럴 패턴에 단어 경계 자동 적용 — "fix"→"prefix",
     "auth"→"author" 부분 문자열 오탐 제거 (한국어 어간 매칭은 유지).
  3. 파일 스캔이 홈 디렉터리 전체를 walk하던 문제 — 홈/루트 스캔 금지,
     깊이 4단계·2만 항목 제한.
- **`nextjs` 규칙(이후 삭제)**: 파일 존재만으로 모든 프롬프트에 auto
  발동하던 것을 파일+프롬프트 AND 조건으로 전환.
- 전수 리뷰에서 발견된 잔존 참조 정리: CLAUDE.md의 skills-lock.json 유령
  참조(타 저장소 내용 혼입), 잔존 스킬 9개 본문의 삭제 스킬 참조 14건,
  MODES.md의 미존재 `/sc:business-panel` 표기.

### Changed
- **FLAGS.md, CONTEXTS.md, MCP_SERVERS.md → `optional/`로 이동** — 상시
  로드에서 온디맨드 로드로 전환. `@import`는 RULES/PRINCIPLES/MODES/
  CONVENTIONS 4개만 유지.
- **RULES.md 증류** (3,352 → ~1,100 단어): 유지 대상은 난이도 평가,
  Two-Stage Review, PDCA, Circuit Breaker(훅 연동), Direction Correction
  Rule, No Co-Authored-By(하네스 기본값 명시적 오버라이드), File
  Organization, Project Rules, `/goal` 요약(상세는 GOAL_PATTERNS.md로
  일원화).
- **PRINCIPLES.md 증류** (657 → ~350 단어): Complexity Timing, Simplicity
  Checks, Search Before Building, Harness Engineering만 유지.
- **MODES.md 축소** — Quick Reference 표 + `optional/MODE_*.md` 포인터만
  잔류 (상세 내용은 기존 optional 파일과 완전 중복이었음).
- **자체 스킬 8개 description 압축** (composition-patterns, security-audit,
  ui-ux-pro-max, gap-analysis, web-design-guidelines, tdd, audit,
  feature-planner) — 스킬 메타데이터는 idle에도 상시 상주하므로 1-2문장으로
  축소, 트리거 목록은 본문 "When to Use" 섹션으로 이동 (정보 손실 없음).
  서드파티 벤더 스킬은 업스트림 추적성을 위해 미수정.
- **`sync-global.sh`** — v3.0 파일 세트 반영, `optional/` 동기화 추가,
  구버전 루트 파일(FLAGS/CONTEXTS/MCP_SERVERS/KNOWLEDGE.md) 자동 정리.
- skill-rules.json에서 매처가 지원하지 않는 죽은 `exit_codes` 필드 제거.
- Verification Iron Law는 규칙 섹션에서 제거되었지만 CONTEXT.md 어휘
  정의로 존속 (개념 참조는 유효).
- `.superclaude-metadata.json` 에이전트 목록 정정 (구버전 18개 목록의
  실제 디렉터리 불일치도 함께 해소).

### Removed
- **하네스/모델 기본값과 중복되는 규칙** — RULES.md: Verification Iron
  Law, Persistence Enforcement, Workflow Rules, Planning Efficiency,
  Scope Discipline, Professional Honesty, Temporal Awareness, Tool
  Optimization, Workspace Hygiene, Implementation Completeness, Agent
  Orchestration/Worker/Model Selection/Error Recovery, Code Organization,
  Code Simplicity Guard. PRINCIPLES.md: SOLID 정의, Decision Framework,
  Quality Philosophy. CLAUDE.md: 스킬 카테고리 표, 에이전트 표, Memory
  Management 섹션 (하네스가 매 세션 자동 주입하는 목록과 중복).
- **KNOWLEDGE.md 삭제** — 근거 없는 ROI 수치(자체 "No unsupported
  numbers" 규칙 위반), 모델 기본값 pitfall, MODES.md와 중복되는 표.
- **스킬 통폐합 139 → 60**:
  - 주제 가이드 51개 ("○○ 가이드를 실행합니다"형: a11y, api-design,
    architecture, auth, backup, caching, cicd, clean-arch, clean-code,
    code-smell, commit-msg, cqrs, db-design, ddd, design-patterns, docker,
    env, error-handling, event-driven, fastapi, file-upload, git-workflow,
    graphql, hexagonal, i18n, logging, microservices, migration,
    monitoring, monorepo, naming, nestjs, nextjs, pagination,
    perf-optimize, pwa, queue, rate-limit, refactoring, regex, remix,
    responsive, scaling, seo, solid, state, svelte, testing, versioning,
    vue, websocket) — 모델이 네이티브로 보유한 교과서 지식의 재포장.
  - 범용 명령 래퍼 28개 (analyze, build, cleanup, code-review, debug,
    design, document, estimate, explain, git, implement, improve, index,
    load, orchestrate, pm, reflect, research, save, select-tool, spawn,
    spec-panel, task, template-skill, test, think, troubleshoot,
    workflow) — 하네스/모델 기본 동작의 얇은 래퍼 (business-panel은 고유
    기능이라 유지).
  - 잔존 60개 기준: ① 기계 장치·데이터(BM25, Git 체크포인트, 훅 연동)
    ② 프레임워크 코어 ③ 검증된 큐레이션(Vercel 가이드라인 등) ④ 서드파티
    벤더(Impeccable 18, Anthropic 문서/디자인 스킬, grill-with-docs).
  - skill-rules.json 60 → 23 규칙, help 스킬 재작성.
- **에이전트 통폐합 23 → 9**: 범용 페르소나 14개 삭제(backend-architect,
  frontend-architect, system-architect, devops-architect,
  performance-engineer, quality-engineer, python-expert,
  refactoring-expert, requirements-analyst, root-cause-analyst,
  technical-writer, learning-guide, socratic-mentor, pm-agent) — 하네스의
  general-purpose + model 오버라이드로 동일 수행 가능한 역할 래퍼.
  pm-agent는 pm 스킬 삭제로 이미 고아 상태였음. 잔존 9개 = 프레임워크
  배선(RULES 보안 에스컬레이션, 모드, 스킬 연동) 또는 고유 실행
  구성(worktree 격리, Agent Teams) 보유.

## [2.3.0] - 2026-05-20

### Added
- **`/grill-with-docs` 스킬 통합** (MIT, [mattpocock/skills](https://github.com/mattpocock/skills), Copyright (c) 2026 Matt Pocock) — 기존 도메인 모델 stress-test를 위한 1대1 인터뷰 스킬.
  - `skills/grill-with-docs/SKILL.md` 신규 — 한 번에 한 질문, 추천답 동반, 코드 우선 탐색, 용어 충돌 즉시 챌린지, `CONTEXT.md` 인라인 갱신, ADR 3조건 충족 시만 제안.
  - `skills/grill-with-docs/CONTEXT-FORMAT.md` 신규 — 도메인 어휘 사전 형식 가이드 (glossary-only, 단일/멀티 컨텍스트, 항목 형식, 금지 사항, 갱신 규칙).
  - `skills/grill-with-docs/ADR-FORMAT.md` 신규 — `docs/adr/NNNN-slug.md` 순차 번호 + 3조건 게이트(되돌리기 어려움 / 컨텍스트 없이는 놀라움 / 진짜 트레이드오프).
  - `skills/grill-with-docs/LICENSE` — 원본 MIT 라이선스 전문 (verbatim 보존).
  - 루트 `CONTEXT.md` 신규 — SuperClaude++ 자체 도메인 어휘 사전 (Skill, Agent, Hook, Harness Mode/Engineering, /goal, Strong/Weak Criteria, Verification Iron Law, Confidence Check, Two-Stage Review, Difficulty Assessment, Circuit Breaker, Agent Struggle Report, Persona, MCP Server, Worktree, Generator+Validator, Goal vs Loop, NOT-skills 혼동 방지). `/grill-with-docs` 사용 시 stress-test 기준점.
- **`/brainstorm` 보강** — `grill-me` 원본의 3대 행동 규칙(한 번에 한 질문 / 추천답 동반 / 코드 우선 탐색)을 `Interview Discipline` 절로 흡수. `/grill-with-docs`로의 See Also 링크 추가. 별도 `/grill-me` 스킬은 만들지 않음(중복 방지).
- **`NOTICE.md` 갱신** — `grill-with-docs` 섹션 추가. 출처(mattpocock/skills), 원본 경로(`engineering/grill-with-docs/` + `productivity/grill-me/`), 라이선스(MIT), 저작권(Copyright (c) 2026 Matt Pocock), 통합 시점(2026-05-20), 통합 시 수정사항을 명시.
- **`CLAUDE.md`** Domain Skills 섹션에 **Domain Modeling** 카테고리 신설 — `/grill-with-docs`와 `/brainstorm`의 역할 분리 명시.
- **`README.md`** Inspirations & Integrations 섹션에 mattpocock/skills 출처 추가, What's New에 v2.3 항목 추가.

### Changed
- 총 skill 수: **139 → 140** (`CLAUDE.md`, `README.md`, `plugin.json`, 디렉토리 코멘트 일괄 갱신).
- `plugin.json` — version `2.2.0 → 2.3.0`, description에 `/grill-with-docs domain modeling` 명시, keywords에 `domain-modeling`, `grill-with-docs` 추가.

### Rationale
- 우리 프레임워크는 이미 `/brainstorm`, `/confidence-check`, `/feature-planner`로 *새 기능 요구사항 탐색* 영역을 커버하고 있었음. 그러나 **기존 도메인 모델에 대한 stress-test**(용어 충돌, 모호한 어휘, 결정-코드 모순) 영역은 비어 있었음 — `grill-with-docs`가 이 공백을 정확히 채움.
- `/grill-with-docs`의 진짜 차별점은 **`CONTEXT.md`(도메인 어휘 사전)와 ADR을 인라인 갱신하는 워크플로우**다. 단순히 또 하나의 인터뷰 스킬이 아님.
- 가장 큰 함정: 빈 `CONTEXT.md` 컨벤션만 도입하고 실제로 채우지 않으면 죽은 레이어가 됨. 따라서 SuperClaude++ 레포 자체에 모범 사례로 루트 `CONTEXT.md`를 채워, 신규 사용자가 즉시 "이렇게 쓰는 거구나"를 보고 시작할 수 있게 함.
- `grill-me` 원본 스킬은 별도 포팅하지 않음 — 기능이 `/brainstorm`과 거의 동일하기 때문. 대신 `grill-me`의 행동 규칙만 `/brainstorm`에 흡수하여 사용자가 어느 스킬을 부를지 헷갈리지 않게 함.

### Attribution
- 원본 라이선스: MIT (Copyright (c) 2026 Matt Pocock)
- 원본 레포: https://github.com/mattpocock/skills
- 출처 추적 위치: 루트 `NOTICE.md`, 각 신규 파일 상단 주석, 본 CHANGELOG 항목, `README.md` Inspirations & Integrations 섹션

## [2.2.0] - 2026-05-14

### Added
- **`/goal` 명령 통합** (Claude Code 2.1.139+, 2026-05-12 출시) — 자율 실행 루프를 네이티브 빌트인에 위임.
  - `optional/GOAL_PATTERNS.md` 신규 (214줄) — 핵심 원칙 3종, 안전 패턴 5종 (Test-Driven / Migration Drain / Backlog Drain / Size Budget / PR Acceptance), 안티 패턴 5종, `/loop` vs `/goal` 결정표, SC++ 워크플로우 진입점 매트릭스, 운영 체크리스트.
  - `CLAUDE.md` Workflow Integration에 **Goal Lock** 단계 신설 — Pre-Implementation과 Planning 사이에서 Strong success criteria 충족 시 `/goal "<verifiable condition>"`을 발동.
  - `CLAUDE.md` Optional References에 `GOAL_PATTERNS.md` 등록.
  - `MODES.md` Harness Mode에 **Autonomous Loop via `/goal`** 절 추가 — DELIVER 조건을 4가지 패턴(Feature / Migration / File-split / Backlog)으로 표준화. Soft check 경고와 안전망 명시.

### Changed
- **Persistence Enforcement 절 재작성** (RULES.md) — 수동 "max 10 iterations" 트래킹을 제거하고 `/goal` 위임으로 단순화. 3+ Fixes Architecture Rule(Circuit Breaker), Verification Iron Law(hard evidence), Two-Stage Review 3중 안전망은 **`/goal` 사용 시에도 항상 활성**임을 명시.
- **Goal Definition Protocol 강화** (RULES.md) — Strong vs Weak Criteria 표에 `/goal` 진입 조건 추가. "Weak criteria는 절대 `/goal`에 넘기지 마라 — 무한 루프 보장" 경고. 권장/금지 조건 예시 제공.

### Rationale
- `/goal`의 종료 판정은 **작은 모델의 소프트 체크**이므로 환각 위험이 존재. 따라서 조건은 **command exit code / count / file existence / GitHub state 기반**으로 작성해야 한다.
- SC++ 안전장치(Circuit Breaker, Verification Iron Law, Two-Stage Review)는 `/goal`을 override하여 품질 게이트 역할을 유지한다.
- `--safe-mode`는 phase별 사용자 승인을 요구하므로 `/goal`과 함께 사용하지 않는다.

## [2.1.0] - 2026-04-17

### Added
- **Impeccable Design Language 통합** (Apache 2.0, pbakaus/impeccable v2.1.1) — AI가 생성한 UI의 "AI slop" 아이덴티티 문제를 해결하기 위한 디자인 어휘 시스템.
  - 신규 skill 18개: `/impeccable [craft|teach|extract]` (엔트리 + context 관리), `/shape`, `/layout`, `/typeset`, `/colorize`, `/animate`, `/delight`, `/polish`, `/critique`, `/design-audit`, `/harden`, `/optimize`, `/clarify`, `/distill`, `/quieter`, `/bolder`, `/adapt`, `/overdrive`
  - 7개 도메인 reference: typography, color-and-contrast, spatial-design, motion-design, interaction-design, responsive-design, ux-writing
  - 총 skill 수: 121 → 139
  - 기존 `/frontend-design` (Anthropic 원본) 유지, `/impeccable`은 동일 계보의 확장판으로 병렬 제공
  - `NOTICE.md` 추가 — 통합 skill의 저작권/라이선스 추적

### Changed
- Impeccable 원본의 `audit` skill을 **`design-audit`**으로 리네이밍 — SuperClaude++ 기존 `/audit` (프로젝트 룰 검증, Core Skill)과 네임스페이스 충돌 회피
  - 충돌 영향 skill 내부 참조 (`/audit` → `/design-audit`) 일괄 치환: `skills/design-audit/SKILL.md`, `skills/critique/SKILL.md`
- `skills/impeccable/SKILL.md`의 `<post-update-cleanup>` 블록 제거 (신규 설치 시 불필요)
- `CLAUDE.md` Domain Skills 섹션에 Impeccable 카테고리 추가, skill 카운트 139 반영

## [2.0.3] - 2026-04-15

### Fixed
- **macOS 호환성 수정** — Python 3.10+ 전용 문법을 Python 3.9 호환으로 변경:
  - `scripts/skill-matcher.py`: `dict | None` (PEP 604) → `from __future__ import annotations` 추가
  - `skills/mcp-builder/scripts/evaluation.py`: `str | None` (PEP 604) → `from __future__ import annotations` 추가
  - `skills/document-skills/{pptx,docx}/ooxml/scripts/pack.py`: `match/case` (PEP 634) → `if/elif/else`로 변환
  - `skills/document-skills/{pptx,docx}/ooxml/scripts/validate.py`: `match/case` (PEP 634) → `if/elif/else`로 변환
- **macOS BSD grep 호환성 수정** — `grep -oP` (GNU 전용)를 `grep -oE` + `sed`로 대체:
  - `scripts/pre-compact-note.sh`: Perl regex `\K` 제거
  - `scripts/post-write-check.sh`: Perl regex `\K` 제거

### Changed
- **README.md**: Requirements 섹션에 Platform Support 테이블 추가, Windows는 WSL2 필수 명시

---

## [2.0.2] - 2026-04-14

### Added
- **DESIGN.md 통합** ([source](https://github.com/VoltAgent/awesome-design-md)):
  Google Stitch DESIGN.md 포맷을 디자인 파이프라인에 통합. AI 에이전트가 읽는 디자인 시스템 문서로 일관된 UI 생성 지원.

  **templates/visual-design.template.md (신규)**:
  - Google Stitch 9-section 포맷 템플릿 (Visual Theme, Color, Typography, Components, Layout, Depth, Do/Don'ts, Responsive, Agent Prompt Guide)
  - 커스텀 DESIGN.md 작성 시 즉시 사용 가능

  **skills/frontend-design 업데이트**:
  - DESIGN.md Integration 섹션 추가: DESIGN.md 존재 시 디자인 토큰의 authoritative source로 사용
  - DESIGN.md 미존재 시 awesome-design-md 또는 `/ui-ux-pro-max --persist` 제안

  **skills/ui-ux-pro-max 업데이트**:
  - Step 2c 추가: 기존 DESIGN.md (Google Stitch Format) 사용 워크플로우
  - `npx getdesign@latest add {brand}` (66 brands) 설치 가이드
  - Design Pipeline에 DESIGN.md를 Step 0 (source of truth)으로 추가

  **CLAUDE.md 업데이트**:
  - Workflow Integration의 Design 단계에 DESIGN.md 우선 참조 추가
  - DESIGN.md 섹션 신규: AGENTS.md/DESIGN.md 역할 구분표, 사용 방법

  **README.md 업데이트**:
  - DESIGN.md (Visual Design System) 섹션 추가
  - Directory Structure에 visual-design.template.md 반영
  - Credits에 awesome-design-md 추가

### Sources & Inspiration
- [VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md) — 66 brand design systems (Google Stitch DESIGN.md format). MIT License
- [Google Stitch DESIGN.md](https://stitch.withgoogle.com/docs/design-md/overview/) — DESIGN.md format specification

---

## [2.0.1] - 2026-04-08

### Added
- **devils-advocate 스킬 통합** ([source](https://github.com/notmanas/claude-code-skills/tree/main/skills/devils-advocate)):
  AI/사람의 결정, 계획, 코드, 설계를 구조화된 프레임워크로 도전하는 비판적 리뷰 레이어.

  **skills/devils-advocate (신규)**:
  - Steel-manning → Structured Frameworks → Blind Spot Check → Verdict 4단계 프로세스
  - 6개 질문 프레임워크: Pre-mortem (Gary Klein), Inversion (Charlie Munger), Socratic Questioning (6 types), Steel-manning, Six Thinking Hats (de Bono), Five Whys (Reverse)
  - 11개 엔지니어링 블라인드 스팟: Security, Scalability, Data Lifecycle, Integration Points, Failure Modes, Concurrency, Environment Gaps, Observability, Deployment, Multi-Tenancy, Edge Cases
  - 12개 AI 특유 약점: Happy Path Bias, Scope Acceptance, Confidence Without Correctness, Test Rewriting, Pattern Attraction, Reactive Patching, Context Rot, Library Hallucination, Architectural Inconsistency, XY Problem Blindness, Over-Abstraction, Security as Afterthought
  - Genuine vs Performed Thoroughness 판별 기준
  - 최대 7개 concern, severity 순 정렬, "so what?" + actionability 테스트 필수
  - Verdict: Ship it / Ship with changes / Rethink this

  **기존 워크플로우 보완점**:
  - `/code-review`는 체크리스트 기반 → `/devils-advocate`는 사고 프레임워크 기반
  - `/confidence-check`은 "시작 전" → `/devils-advocate`는 "완료 후"
  - Two-Stage Review는 "요구사항 충족?" → `/devils-advocate`는 "이 결정 자체가 맞아?"

  **통합 내역**:
  - `CLAUDE.md` Domain Skills에 Critical Review 카테고리 추가
  - `.claude/skill-rules.json`에 suggest 트리거 추가 (한국어 7개 + 영어 4개 패턴)
  - 레퍼런스 3파일 on-demand 로딩 (idle 시 0-token)

### Sources & Inspiration
- [notmanas/claude-code-skills](https://github.com/notmanas/claude-code-skills) — Devil's Advocate skill, reference knowledge base (~1,100 lines)

---

## [2.0.0] - 2026-04-08

**패러다임 전환**: prompt-dependent → system-enforced

### Breaking Changes
- `commands/` 디렉토리 삭제 → `skills/`로 통합 (82개 command → 120 skills)
- `install.sh` 삭제 → `plugin.json`으로 대체 (`/plugin install github:excatt/superclaude-plusplus`)
- `/sc:` 접두사 폐기 → `/analyze`, `/brainstorm` 등으로 직접 호출
- `BUSINESS_PANEL_EXAMPLES.md`, `BUSINESS_SYMBOLS.md`, `RESEARCH_CONFIG.md` → `optional/`로 이동

### Added

- **AGENT.md Frontmatter (18 agents)**:
  - 모든 에이전트에 `model`, `tools`, `disallowedTools`, `maxTurns`, `effort` frontmatter 추가
  - Read-only 에이전트 (security-engineer, codebase-gc 등)에 Write/Edit 비허용 강제
  - Research 에이전트 (deep-research-agent)에 WebFetch/WebSearch 활성화
  - Effort Level ↔ 난이도 매핑: Simple→low, Medium→medium, Complex→high, Complex+→max

- **New Agents (+5)**:
  - `harness-worker` — Harness IMPLEMENT 단계 워커 (worktree 격리)
  - `generator` — Generator+Validator 쌍의 생성 담당
  - `validator` — Generator+Validator 쌍의 검증 담당 (Read-only)
  - `team-implementer` — Agent Teams 구현 담당
  - `team-reviewer` — Agent Teams 코드 리뷰 담당 (Read-only, opus)

- **Skill Auto-Activation System**:
  - `.claude/skill-rules.json` — 57개 스킬 규칙, 332개 트리거 패턴 (한국어 200개 + 영어 132개)
  - `scripts/skill-matcher.py` — UserPromptSubmit hook으로 프롬프트 기계적 매칭 (0.049초)
  - 키워드 테이블 (Claude 판단) → JSON config + hook (시스템 강제)
  - 한국어 자연어 트리거: "에러 났어", "설명해줘", "커밋해", "느려", "예쁘게" 등

- **Safety & Security**:
  - `scripts/circuit-breaker.sh` — 동일 에러 3회 반복 시 자동 중단 (Stop hook)
  - `scripts/injection-scanner.py` — MCP 응답 prompt injection 스캔 (PostToolUse hook)
  - `FileChanged` hook — .env 파일 변경 감지 경고

- **Parallel Execution**:
  - Worktree 격리 — harness-worker, generator, refactoring-expert, python-expert에 `isolation: worktree`
  - Agent Teams (실험적) — `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1` 환경변수 활성화
  - Harness Mode 워크플로우: INTENT → SCAFFOLD → TEAM → IMPLEMENT → VERIFY → DELIVER
  - Generator+Validator 루프 패턴

- **New Hooks (+6 types, 16 total)**:
  - `TaskCompleted` — Two-Stage Review 자동 트리거
  - `SubagentStop` — 서브에이전트 결과 알림
  - `FileChanged` — .env 보안 경고
  - `ConfigChange` — 설정 변경 유효성 검증
  - `InstructionsLoaded` — 프로젝트 컨텍스트 자동 로딩
  - `UserPromptSubmit` — skill-matcher.py 추가

- **Dynamic Context Injection**:
  - 6개 핵심 스킬에 `!` backtick 구문으로 실시간 상태 주입
  - verify, confidence-check, tdd, build-fix, checkpoint, security-audit

- **New Skills**:
  - `/config-doctor` — 프레임워크 설정 무결성 진단
  - `/fix-pr` — PR 리뷰 코멘트 자동 수집 및 수정

- **Distribution**:
  - `plugin.json` — Claude Code Plugin manifest
  - `/plugin install github:excatt/superclaude-plusplus`로 설치

### Changed
- **Documentation**:
  - 프레임워크 문서 전체 영어 전환 (Claude 토큰 효율 향상). 한국어 트리거 키워드만 유지
  - `CLAUDE.md` v2.0 구조로 재작성
  - `RULES.md` Effort Level 매핑 추가, Task tool → Agent tool 용어 변경
  - `MODES.md` Harness Mode v2.0 + Orchestration Mode 병렬 실행 추가
  - `README.md` v2.0 전면 재작성 + 참고 출처 (커뮤니티 10개 + 공식 9개)
  - `docs/PLAN-v2.0.md` 마이그레이션 계획 문서

### Sources & Inspiration
- [awesome-claude-code](https://github.com/hesreallyhim/awesome-claude-code) — 생태계 분석 출발점
- [Claude Code Infrastructure Showcase](https://github.com/diet103/claude-code-infrastructure-showcase) — Hook 기반 Skill Auto-Activation 패턴
- [Trail of Bits Security Skills](https://github.com/trailofbits/skills) — 보안 스킬 + injection 방어
- [cc-devops-skills](https://github.com/akin-ozer/cc-devops-skills) — Generator+Validator 쌍 패턴
- [Ralph for Claude Code](https://github.com/frankbria/ralph-claude-code) — Circuit Breaker 패턴
- [Superpowers](https://github.com/obra/superpowers) — Subagent-Driven Development
- [parry](https://github.com/vaporif/parry) — Prompt injection scanner
- Official Claude Code features (2026-04): AGENT.md frontmatter, Agent Teams, Worktree isolation, Dynamic Context Injection, Plugin system, 26 hook types

---

## [0.9.12] - 2026-04-02

### Added
- **ECC 분석 후 3개 요소 선별 적용** ([source](https://github.com/affaan-m/everything-claude-code), MIT License):
  everything-claude-code (36 agents, 147 skills) 분석 후 SuperClaude++에 보완적인 3개 요소를 선별 적용.

  **skills/tdd (신규)** (from `tdd-workflow` skill):
  - RED-GREEN-REFACTOR 주기 강제 + Git checkpoint 의무화
  - RED Gate: "production code 수정 전 반드시 RED 상태 확인" — Verification Iron Law의 구체적 실행 프로토콜
  - 각 Phase별 commit 규칙 (`red:`, `green:`, `refactor:` prefix)
  - Anti-patterns 7개 (테스트 전 구현, 이미 통과하는 테스트, REFACTOR 스킵 등)

  **RULES.md - 구조화된 Session Save** (from `save-session`/`resume-session` commands):
  - 장시간 작업/디버깅 시 구조화된 세션 스냅샷 저장 프로토콜 추가
  - 핵심 구조: What WORKED / What Did NOT Work / What Has NOT Been Tried Yet / Exact Next Step
  - "What Did NOT Work" 섹션이 wheel-spinning(같은 실패 반복) 방지의 핵심

  **RULES.md - Confidence-Based Review Filtering** (from `code-reviewer` agent):
  - Two-Stage Review Stage 2에 "80% 이상 확신 이슈만 보고" 필터 추가
  - 80% 미만 → Minor(informational)로 분류하여 리뷰 노이즈 감소

### Changed
- **`/tdd` 자연스러운 트리거 연결**:
  - Auto-Invoke: 명시적 "TDD" 키워드 → 버그 수정/새 기능 + `tests/` 존재 시 **제안**으로 변경
  - Proactive Suggestions: `/tdd` 항목 추가 (테스트 가능 기능 + tests/ 존재)
  - Goal Definition Protocol: "테스트 작성 → 통과" 목표 변환 시 + 테스트 인프라 존재 → `/tdd` 자동 제안 조건 명시

---

## [0.9.11] - 2026-04-01

### Added
- **gstack 분석 후 3개 요소 선별 적용** ([source](https://github.com/garrytan/gstack), MIT License):
  gstack (Garry Tan, 31 skills, Playwright 데몬, 스프린트 워크플로우) 분석 후 SuperClaude++에 보완적인 3개 요소를 선별 적용.

  **PRINCIPLES.md - Search Before Building 원칙 추가** (from ETHOS.md):
  - Core Patterns에 3-Layer 조사 프레임워크 추가: Tried-and-true → New-and-popular → First-principles
  - Eureka gate: 기존 솔루션이 증명 가능하게 틀리거나 없을 때만 직접 구현 허용
  - 기존 KISS/YAGNI와 보완적으로 동작 ("구현 전에 검색부터")

  **skills/web-design-guidelines - AI Slop Detection 추가** (from `/plan-design-review`):
  - Visual Anti-patterns 10개: purple gradient, 3-column icon grid, cookie-cutter layout 등
  - Hard Rejection Criteria 7개: 템플릿과 구별 불가, 기본 Tailwind 색상, 브랜드 정체성 부재 등
  - AI 생성 generic UI를 자동 감별하여 재작업 요구

  **skills/security-audit (신규)** (from `/cso`):
  - 7-Phase 보안 감사: Architecture Census → Secrets → Dependencies → OWASP Top 10 → STRIDE → LLM Security → False Positive Filtering
  - Phase 6 LLM & AI Security: 프롬프트 인젝션 벡터, 도구 호출 검증, API 키/비용 노출, 출력 보안, 스킬 서플라이 체인
  - 발견사항별 Confidence 1-10 스코어링 (6+ 만 보고, 5이하 정보 제공만)
  - gstack의 14단계에서 핵심 7단계로 압축, LLM Security Phase는 거의 전량 반영

---

## [0.9.10] - 2026-03-24

### Fixed
- **statusline 업데이트 체크 개선** (`scripts/statusline.sh`):
  - 버전 확인 방식을 `npm view` → `claude --version`으로 변경 (native install 대응)
  - 캐시 만료 정책 추가: 영구 캐시 → 24시간 만료 후 자동 갱신

---

## [0.9.9] - 2026-03-18

### Added
- **Antigravity Kit 체리피킹** ([source](https://github.com/vudovn/antigravity-kit), MIT License):
  [Antigravity Kit](https://github.com/vudovn/antigravity-kit) (20 에이전트, 36 스킬, 11 워크플로우) 분석 후 SuperClaude++에 보완적인 2개 요소를 선별 적용.

  **MODES.md - Brainstorming Mode 강화** (from `dynamic-questioning.md`):
  - **Questioning Principles** 3개 추가: Questions Reveal Consequences, Trade-off 명시, Default 제공
  - AG Kit의 800줄 Dynamic Questioning 방법론에서 핵심 원칙만 추출 (5줄)
  - 기존 소크라틱 대화 + Orchestration Mode 4x4 Strategy와 보완적으로 동작

  **scripts/checklist.sh** (신규, inspired by AG Kit `checklist.py`):
  - 우선순위 기반 프로젝트 검증 스크립트: P0(보안) → P1(린트) → P2(테스트) → P3(빌드) → P4(의존성)
  - 프로젝트 도구 자동 감지 (TypeScript, ESLint, ruff, mypy, pytest, vitest 등)
  - `--quick` 모드 (P0-P1만 실행)
  - MCP 서버 없는 환경에서 `/verify`, `/audit`의 fallback으로 사용

---

## [0.9.8] - 2026-03-17

### Added
- **oh-my-agent 프로토콜 적응** ([source](https://github.com/first-fluke/oh-my-agent), MIT License):
  [oh-my-agent](https://github.com/first-fluke/oh-my-agent)의 `_shared/` 공유 프로토콜에서 7개 개념을 선별하여 SC++ 맥락에 맞게 적응.

  **RULES.md**:
  - **Difficulty Assessment & Protocol Branching** (from `difficulty-guide.md`): Simple/Medium/Complex 3단계 난이도 평가 + 프로토콜 분기. 원본은 파일 수 기반이나 SC++에서는 패턴 매치, 크로스모듈, 변경 성격 등 다차원 평가로 확장
  - **Two-Stage Review Auto-pass** (from `phase-gates.md`): Stage 1/2에 자동통과 조건 추가 (Simple + diff <50줄 등). 원본 IMPL_GATE/VERIFY_GATE 개념을 기존 Two-Stage Review에 통합
  - **Stage 3: Cascade Impact Review** (from `multi-review-protocol.md` Step 16): 11단계 리뷰 중 SC++에 가장 필요한 "다른 모듈 영향 검증" 1개를 선별 적용
  - **Direction Correction Rule** (from `session-metrics.md` Clarification Debt): 점수 기반 CD 시스템을 CLI 없이 동작하는 횟수 기반 규칙으로 단순화 (correct 2+→재확인, redo 2+→중단)

  **optional/REASONING_TEMPLATES.md** (신규, from `reasoning-templates.md`):
  - Debugging Hypothesis Loop, Architecture Decision Matrix, Cause-Effect Chain, Refactoring Judgment, Performance Bottleneck Analysis 5개 템플릿 적응
  - Requirement Decomposition 1개 추가 (oh-my-agent `prompt-structure.md` 4요소 + SC++ Goal Definition Protocol 결합)

  **optional/CONTEXT_BUDGET.md** (신규, from `context-budget.md` + `context-loading.md`):
  - 원본은 Serena MCP(find_symbol) 기반이나 SC++에서는 Read offset/limit + Grep 기반으로 재설계
  - 난이도별 토큰 예산, 파일 읽기 전략, 오버플로우 증상 대응표

  **optional/WORKER_TEMPLATES.md** (개편, from `prompt-structure.md` + `phase-gates.md`):
  - 기존 3개 템플릿에 4요소 구조(Goal/Context/Constraints/Done When) 적용
  - Cascade Impact Reviewer 템플릿 추가
  - 난이도 연동 리뷰 분기

  **MODES.md**: Progressive Context Loading에 난이도 컬럼 추가, 리소스 로딩 가이드
  **CLAUDE.md**: Workflow Integration에 Step 0 반영, Optional References 섹션 추가

---

## [0.9.7] - 2026-03-06

### Changed
- **optional/ 중복 파일 6개 삭제**: CONTEXTS.md, KNOWLEDGE.md, PATTERNS.md, RESEARCH_CONFIG.md, BUSINESS_PANEL_EXAMPLES.md, BUSINESS_SYMBOLS.md (루트가 원본, ~6,700 토큰 분량 중복 제거)
- **코어 파일 교차 중복 제거 (~900 단어, -13% 절감)**:
  - RULES.md (540→456줄): Quick Reference 제거, Struggle Report/Error Recovery/Simplicity Guard/Defense-in-Depth 압축, Rationalization Prevention 제거
  - FLAGS.md (115→99줄): Mode Activation 테이블 → MODES.md 참조, MCP 테이블 인라인화
  - MCP_SERVERS.md (133→39줄): 7개 서버 개별 섹션 → 통합 테이블, Flag Reference 제거
  - CONVENTIONS.md (164→143줄): uv/pnpm 기본 명령어 코드 블록 제거 (Claude가 이미 아는 내용)
- **README.md**: 디렉토리 구조에서 삭제 파일 반영

---

## [0.9.6] - 2026-03-06

### Added
- **UI UX Pro Max 통합** ([source](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)):
  BM25 검색 엔진 기반 UI/UX 디자인 인텔리전스를 스킬 래퍼 방식으로 통합.

  **`/ui-ux-pro-max` 스킬** (`skills/ui-ux-pro-max/`):
  - 67개 UI 스타일, 96개 컬러 팔레트, 57개 폰트 페어링, 100개 추론 규칙
  - 13개 기술 스택 가이드라인 (React, Next.js, Vue, Svelte, Flutter 등)
  - BM25 검색 엔진 (Python, 외부 의존성 없음)
  - 디자인 시스템 자동 생성 (`--design-system`) 및 영속화 (`--persist`)
  - 도메인별 검색: style, color, typography, product, landing, chart, ux, icons, react, web

  **기존 스킬과의 파이프라인**:
  - `/ui-ux-pro-max` (디자인 결정) → `/frontend-design` (구현) → `/web-design-guidelines` (리뷰)

  **CLAUDE.md 업데이트**:
  - Proactive Suggestions에 UI/UX 디자인 트리거 추가
  - Frontend 도메인 스킬 목록에 추가
  - Workflow Integration에 Design 파이프라인 추가

---

## [0.9.5] - 2026-02-24

### Changed
- **Core 파일 토큰 최적화** (~30% 감소):
  - **RULES.md**: 732 → 540줄 (-26%) - 중복 제거 + optional/ 참조화
    - Auto-Skill/Proactive Suggestion 테이블 → CLAUDE.md 참조 (중복 제거)
    - Python/Node.js/Security 규칙 → `optional/PROJECT_RULES.md` 참조
    - Note/Learning/Memory 프로토콜 → `optional/PROTOCOLS.md` 참조
    - Worker Templates → `optional/WORKER_TEMPLATES.md` 참조
  - **MODES.md**: 415 → 213줄 (-49%) - 상세 내용 optional/ 분리
    - Orchestration Mode: 161줄 → 12줄 요약 (핵심 파이프라인만 유지)
    - Harness Mode: 82줄 → 14줄 요약 → `optional/MODE_Harness.md` 참조

### Added
- **optional/ 분리 파일 4개**:
  - `optional/WORKER_TEMPLATES.md` - Implementer/Spec/Quality Reviewer 프롬프트 템플릿
  - `optional/PROJECT_RULES.md` - Python/Node.js Dockerfile/CI 패턴, Security Checklist
  - `optional/PROTOCOLS.md` - Note/Learning/Memory 프로토콜 상세
  - `optional/MODE_Harness.md` - Harness Mode 5-Phase 워크플로우 상세

---

## [0.9.4] - 2026-02-24

### Added
- **Harness Engineering 통합** ([source](https://openai.com/index/harness-engineering/)):
  OpenAI의 Harness Engineering 방법론에서 영감을 받아, 에이전트 주도 개발을 위한 환경 설계 개념을 프레임워크에 통합.

  **RULES.md - Agent Struggle Report**:
  - 기존 3+ Fixes Architecture Rule 확장: 실패 시 **진단 보고서** 자동 생성
  - Failure Classification: Repo Gap / Architecture Issue / External Dependency / Requirement Issue / Capability Limit
  - Safety Rules: 진단만 (자동 수정 금지), 1회 보고 후 종료 (무한루프 방지), 재시도 결정은 사용자
  - Auto-Skill에 `codebase-gc` 트리거 추가

  **PRINCIPLES.md - Harness Engineering 섹션**:
  - **Repository as Knowledge Base**: 레포 자체가 에이전트의 도메인 지식 원천
  - **Dependency Flow Principle**: `Types → Config → Domain → Service → Runtime → UI` 단방향 흐름
  - **Continuous Harness Improvement**: struggle = signal 철학 (진단만, 자동 수정 금지)

  **MODES.md - Harness Mode**:
  - 5-Phase 워크플로우: Intent → Scaffold → Implement → Verify → Deliver
  - Phase Gate: Scaffold 이후 반드시 사용자 확인
  - Safety Guardrails: Scope Lock, Struggle Escalation, No Silent Decisions
  - Dependency Flow Enforcement, Codebase GC 연동
  - 모드 결합: `--harness --orchestrate`, `--harness --safe-mode` 등

  **agents/codebase-gc.md** (신규):
  - Dead code, 미사용 import, 순환 의존성 탐지
  - Doc-code 동기화 검증, 테스트 커버리지 갭 보고
  - Dependency Flow 위반 감지 (`Types → Config → Domain → Service → Runtime → UI`)
  - Read-only 원칙: 보고만, 수정은 사용자 승인 후

  **FLAGS.md**: `--harness` 플래그 추가
  **CLAUDE.md**: Architecture Alert에 Struggle Report 추가, `codebase-gc` 에이전트 등록

### Changed
- **README.md**: Harness Engineering 섹션 추가, What's Added 업데이트, Agents/Auto-Invoke 테이블 업데이트

---

## [0.9.3] - 2026-02-23

### Added
- **Karpathy Guidelines 통합** ([source](https://github.com/forrestchang/andrej-karpathy-skills)):
  Andrej Karpathy의 [LLM 코딩 문제점 관찰](https://x.com/karpathy/status/2015883857489522876)에서 파생된 미시적 코딩 행동 규칙을 프레임워크에 통합.

  **RULES.md - 5개 새 섹션**:
  - **Framework Meta-Rule**: "신중함 > 속도" 편향 선언. 사소한 작업(오타, 주석, 1줄 수정)에는 판단력 사용
  - **Code Simplicity Guard**: 코드 수준 단순성 규칙 (추상화 타이밍, Senior Engineer Test, Volume Check)
  - **Assumption Transparency**: 가정 명시 의무, 침묵적 해석 선택 금지, 혼란 표면화 ("멈춰라 → 명명하라 → 물어라")
  - **Change Scope Discipline**: 수술적 변경 원칙 (drive-by refactoring 금지, orphan 구분, 변경 추적성 테스트)
  - **Goal Definition Protocol**: 모호한 요청 → 검증 가능한 목표 변환 사전, 강/약 기준 구분

  **RULES.md - 2개 기존 섹션 보강**:
  - **Workflow Rules**: 점진적 구현 원칙 추가 (각 단계 독립 검증, 300줄+ 단일 커밋 Red Flag)
  - **Code Organization**: 스타일 우선순위 피라미드 (현재 파일 > 프로젝트 패턴 > CONVENTIONS.md > 커뮤니티 표준)

  **PRINCIPLES.md - 2개 보강**:
  - **Complexity Timing**: SOLID과 YAGNI 긴장 해소 ("올바르지만 아직 불필요하면 나중에 적용")
  - **KISS 확장**: 리트머스 테스트 4개 추가 (단일 사용 추상화 금지, 불가능 시나리오 에러핸들링 금지, 코드량 자기점검, Senior Engineer Test)

### Changed
- **README.md**: Credits에 Karpathy Guidelines 출처 추가, What's Added에 통합 내용 반영

---

## [0.9.2] - 2026-02-19

### Added
- **peon-ping 사운드 알림 통합**:
  - [peon-ping](https://github.com/PeonPing/peon-ping) 설치 및 Claude Code 연동
  - CESP (Coding Event Sound Pack Specification) 기반 이벤트 알림
  - 8개 이벤트 훅 등록: SessionStart, SessionEnd, SubagentStart, Stop, Notification, PermissionRequest, PostToolUseFailure, PreCompact
  - MCP 서버 (`peon-mcp.js`): Claude가 대화 중 `play_sound` tool로 사운드 재생
  - 설치된 팩 5종: Orc Peon, Human Peasant, GLaDOS, Sarah Kerrigan, Battlecruiser
- **`config/` 디렉토리** (포터블 설정 관리):
  - `config/peon-ping.json`: peon-ping 설정 (볼륨, 팩, 카테고리, Trainer 비활성화)
  - `config/settings.json`: Claude Code settings.json 포터블 버전 (`~` 경로 사용)
- **`scripts/sync-global.sh`**: 프로젝트 → `~/.claude/` 동기화 스크립트
  - 프레임워크 .md 파일 7개 동기화
  - peon-ping config 동기화
  - settings.json 동기화 (`~` → `$HOME` 경로 확장)
  - `--dry-run` 모드 지원

### Changed
- **README.md**: peon-ping Sound Notifications 섹션 추가, Directory Structure 업데이트
- **settings.json**: peon-ping 훅 8개 + MCP 서버 설정 추가

## [0.9.1] - 2026-02-15

### Changed
- **Core config files translated to English** (6 files):
  - CLAUDE.md, FLAGS.md, RULES.md, MODES.md, MCP_SERVERS.md, CONVENTIONS.md
  - PRINCIPLES.md already in English, unchanged
  - Language section in CLAUDE.md retains Korean instruction ("ALWAYS respond in Korean")
- **15 skill files translated to English**:
  - web-design-guidelines, confidence-check, learn, gap-analysis, note, eval-harness,
    python-best-practices, composition-patterns, verify, uv-package, checkpoint, build-fix,
    pytest-runner, react-best-practices, audit
  - 21 skills already in English, unchanged
- **Token efficiency improvement**: ~30-40% savings on system prompt due to English tokenization
  - Korean text consumed 1.5-2.5x more tokens per meaning unit
  - Addresses context overflow issue (previous sessions hitting limit at ~13 turns)

### Files Changed
- 6 core config files + 15 skill SKILL.md files (21 files total, 1,734 lines changed)

## [0.9.0] - 2026-02-14

### Added
- **`/audit` 스킬** (`skills/audit/`):
  - 프로젝트 고유 규칙 검증 (린터가 잡지 못하는 비즈니스 로직, 아키텍처 패턴, 네이밍 컨벤션)
  - RUN 모드: 규칙 실행 + 리포트 + 수정 워크플로우 (전체/개별/건너뛰기)
  - MANAGE 모드: 프로젝트 타입 감지 → 시드 규칙 부트스트랩, 규칙 CRUD
  - Auto-exempt 파일 목록 (lock, generated, docs, fixtures, vendor, CI/CD)
  - Bundle Resources: `references/rule-format.md` (규칙 작성 가이드 + 품질 기준)
  - 예제 규칙 3개: API 응답 형식, 에러 핸들링 패턴, 네이밍 컨벤션
  - 규칙 저장 위치: `.claude/audit-rules/*.md`
- **Auto-Invoke 확장** (24개 → 25개):
  - commit/PR 시 `.claude/audit-rules/` 존재하면 `/audit` 자동 실행
- **Proactive Suggestion 추가**:
  - 새 컨벤션/아키텍처 패턴 정립 시 `/audit manage` 제안

### Changed
- **CLAUDE.md**: Auto-Invoke 테이블에 `/audit` 추가, Workflow Integration에 Verification 단계 추가
- **RULES.md**: Review Loop에 `/verify → /audit` 단계 추가
- **README.md**: Core Skills, Auto-Invoke, Proactive Suggestions, Quality 도메인 업데이트

## [0.8.4] - 2026-02-13

### Changed
- **Python 패키지 매니저 Poetry → uv 전환**:
  - 모든 규칙/컨벤션 문서에서 Poetry 참조를 uv로 교체
  - `pyproject.toml` 형식: `[tool.poetry]` → `[project]` (PEP 621 표준)
  - Lock 파일: `poetry.lock` → `uv.lock`
  - Dockerfile 패턴: `pip install poetry` → `COPY --from=ghcr.io/astral-sh/uv`
  - CI/CD 패턴: `snok/install-poetry` → `astral-sh/setup-uv`
  - 금지 목록: `pip, uv, pipenv` → `pip, poetry, pipenv`
- **스킬 리네임**: `skills/poetry-package/` → `skills/uv-package/` (내용 전면 재작성)
- **python-best-practices 스킬**: uv 기반 명령어 및 PEP 621 pyproject.toml 예시로 교체

### Files Changed
- `RULES.md`, `CONVENTIONS.md`, `CLAUDE.md`, `README.md`
- `skills/uv-package/SKILL.md` (신규, poetry-package 대체)
- `skills/python-best-practices/SKILL.md`
- `.claude/context.md`

## [0.8.3] - 2026-02-11

### Added
- **Session Summary Hook** (`scripts/session-summary.py`):
  - Stop hook에서 매 응답 완료 시 세션 요약 자동 생성
  - `<project>/memory/last-session.md`에 저장 (덮어쓰기 방식)
  - 다음 세션에서 이전 컨텍스트 빠르게 파악 가능
  - 크기 제한: 처음 3개 + 마지막 5개 메시지, 파일 최대 15개
  - JSONL 트랜스크립트에서 `entry.message.role` 구조 파싱
- **convention-check.sh** PostToolUse hook 추가 (templates/settings.json)

## [0.8.2] - 2026-02-11

### Changed
- **statusline.sh 3-Line 간소화 레이아웃 리팩토링**:
  - Line 1: 핵심 정보 (모델, 프로젝트, Git, 언어, Vim, Agent)
  - Line 2: Transcript 경로 (OSC 8 하이퍼링크)
  - Line 3: Context 사용량 + compact 경고
- CC 버전 업데이트 체크 추가 (`~/.claude/.cc_version_cache` 캐시)
- Compact 경고 기능 (context 80%+ 사용 시)

### Removed
- Output style 표시, 토큰 상세, Session ID/시간, TODO 진행상황, Progress bar

## [0.8.1] - 2026-02-09

### Changed
- **Session Chaining → Auto Memory**: Claude Code 내장 Auto Memory 기능 활용으로 전환
  - 커스텀 Session Chaining 기능 제거 (중복 기능)
  - Auto Memory 활용 가이드로 대체
  - `/memory` 명령어로 메모리 확인/편집 안내

### Removed
- **Session Chaining 섹션** (CLAUDE.md, RULES.md)
- **Session Chaining 플래그** (FLAGS.md):
  - `--chain-full`, `--chain-minimal`, `--chain-off`
  - `--auto-restore`, `--no-restore`
- **자동 트리거**: Context Restore, Session Summary
- **커맨드**: `/session-save`, `/session-load`, `/session-end`, `/context-show`, `/context-update`
- **Auto-Invoke 항목**: 세션 시작/종료 관련 2개 항목

### Added
- **Memory Management 섹션** (CLAUDE.md, RULES.md):
  - Auto Memory 내장 기능 설명
  - CLAUDE.md 계층 구조 가이드
  - 명시적 저장 요청 예시

## [0.8.0] - 2026-02-09

### Added
- **Superpowers 통합** (RULES.md):
  - Two-Stage Review System (Spec Compliance → Code Quality)
  - Verification Iron Law ("NO COMPLETION CLAIMS WITHOUT FRESH EVIDENCE")
  - 3+ Fixes Architecture Rule (동일 버그 3회 실패 시 아키텍처 재검토)
  - Worker Templates (Implementer, Spec Reviewer, Quality Reviewer)
- **Auto-Invoke 확장** (17개 → 24개):
  - 테스트 실패 시 `/debug` 자동 실행
  - 복잡한 함수(50줄+) 생성 시 `/code-smell` 자동 실행
  - 에러 핸들링 누락 시 `/error-handling` 자동 실행
  - Next.js 작업 시 `/nextjs` 자동 실행
  - FastAPI 작업 시 `/fastapi` 자동 실행
  - 대규모 변경(10+ 파일) 시 `/checkpoint` 자동 실행
  - 테스트 없는 함수 생성 시 `/testing` 제안

### Changed
- **CLAUDE.md**: Auto-Invoke 테이블 확장
- **README.md**: Auto-Invoke 섹션 업데이트, Superpowers 통합 내용 추가

## [0.7.1] - 2026-02-06

### Changed
- **RULES.md 최적화**: 42.3k → 17k (60% 압축)
  - ASCII 다이어그램 → 테이블 변환
  - 중복 예시 제거, 핵심 템플릿 유지
  - 모든 Auto-Skill 트리거 키워드 보존
  - Python/Node.js 코드 템플릿 보존 (pyproject.toml, Dockerfile)
  - Security Checklist 및 프롬프트 조정 전략 보존
  - 글로벌(`~/.claude/RULES.md`)과 프로젝트 레벨 동기화

## [0.7.0] - 2026-02-06

### Added
- **Proactive Suggestion Rule** (RULES.md):
  - 작업 컨텍스트에 맞는 스킬/에이전트/MCP 서버 적극 제안
  - 실행 전 사용자 확인으로 안전성 보장
  - 코드 품질 트리거 (50줄+ 함수, 복잡한 로직, 중복 코드)
  - 아키텍처/설계 트리거 (API, DB, 패턴, 마이크로서비스)
  - MCP 서버 자동 제안 (Context7, Sequential, Magic, Morphllm, Tavily, Playwright)
  - 에이전트 자동 제안 (10개 전문가 에이전트)
  - 제안 강도 조절 (`--suggest-all`, `--suggest-minimal`, `--suggest-off`)
- **Proactive Suggestion Flags** (FLAGS.md):
  - `--suggest-all`: 모든 관련 도구 적극 제안 (기본값)
  - `--suggest-minimal`: 핵심 도구만 제안
  - `--suggest-off`, `--no-suggest`: 자동 제안 비활성화
  - `--auto-agent`: 에이전트 자동 제안 활성화
  - `--auto-mcp`: MCP 서버 자동 활성화 제안
### Changed
- **CLAUDE.md**: Proactive Suggestions 섹션, Workflow Integration 업데이트
- **README.md**: Proactive Suggestions 섹션 추가, 플래그 문서화

## [0.6.1] - 2026-02-04

### Added
- **Progress Communication** (MODES.md - Orchestration Mode):
  - 핵심 원칙: "Absorb complexity, radiate simplicity"
  - 상황별 자연어 표현 가이드 (기술 용어 → 자연어)
  - 마일스톤 박스 형식 (Phase 완료 시 시각적 피드백)
  - 숨겨야 할 것 vs 보여줄 것 가이드라인

## [0.6.0] - 2026-02-04

### Added
- **Agent Error Recovery** (RULES.md):
  - 실패 유형 분류 (Timeout, Incomplete, Wrong Approach, Blocked, Conflict)
  - 복구 프로토콜 (최대 2회 재시도 → 에스컬레이션)
  - 프롬프트 조정 전략 (EXPLICIT, SCOPE, CONSTRAINT, CONTEXT, REDUCED SCOPE)
  - 에스컬레이션 규칙 (AskUserQuestion으로 4가지 선택지 제공)
  - 부분 성공 처리 (50-99% 완료 시 활용 전략)

### Changed
- **README.md**: Agent Error Recovery 섹션 추가

## [0.5.0] - 2026-02-04

### Added
- **Orchestrator vs Worker Pattern** (RULES.md):
  - 에이전트 역할 분리 (Orchestrator: 조율, Worker: 실행)
  - Worker 프롬프트 템플릿 (CONTEXT + RULES + TASK)
  - 도구 소유권 가이드라인 (Orchestrator용 vs Worker용)
- **Agent Model Selection** (RULES.md):
  - 기본: 부모 모델 상속 (model 파라미터 생략)
  - 필요시 명시적 지정 (haiku/sonnet/opus)
  - Background Agent 필수 규칙 (`run_in_background=True`)
  - Non-blocking Mindset 가이드
- **Orchestration Pipeline** (MODES.md):
  - 4단계 파이프라인: Clarify → Parallelize → Execute → Synthesize
  - AskUserQuestion 4×4 전략 (4 questions × 4 options, Rich descriptions)
  - 의존성 분석 기준 (파일/데이터/논리적 독립)
  - 복잡도별 스폰 패턴 (1-2개 ~ 4+개)

### Changed
- **MODES.md - Orchestration Mode**: 기존 Tool Selection Matrix에 4단계 파이프라인 통합
- **README.md**: Orchestrator/Worker Pattern, Orchestration Pipeline 섹션 추가

## [0.4.0] - 2026-02-02

### Added
- **optional/ 디렉토리**: 선택적 로딩을 위한 상세 문서 분리 (20개 파일)
  - MCP 서버별 상세 가이드 (Context7, Magic, Morphllm, Playwright, Sequential, Serena, Tavily)
  - MODE별 상세 가이드 (Brainstorming, Business_Panel, DeepResearch, Introspection, Orchestration, Task_Management, Token_Efficiency)
  - BUSINESS_PANEL_EXAMPLES.md, BUSINESS_SYMBOLS.md, CONTEXTS.md, KNOWLEDGE.md, PATTERNS.md, RESEARCH_CONFIG.md
- **scripts/convention-check.sh**: 네이밍 컨벤션 자동 체크 스크립트
  - Python snake_case 검사
  - TypeScript camelCase 검사
  - 파일명 규칙 검사

### Changed
- **CONVENTIONS.md**:
  - Python 패키지 관리 규칙 추가 (Poetry 필수, pip/uv/pipenv 금지)
  - Node.js/TypeScript 패키지 관리 규칙 추가 (pnpm 필수, npm/yarn 금지)
  - pyproject.toml, Dockerfile, CI/CD 패턴 예시 추가
- **RULES.md**:
  - Python Project Rules 추가 (Poetry 필수, Detection 규칙)
  - Node.js Project Rules 추가 (pnpm 필수, Detection 규칙)
- **skills/python-best-practices/SKILL.md**:
  - Poetry 필수 규칙 추가
  - pyproject.toml Poetry 형식 예시
  - Docker 패턴 추가
  - poetry run 명령어 사용 가이드
- **skills/react-best-practices/SKILL.md**:
  - Priority 0: Package Management (MANDATORY) 섹션 추가
  - pnpm 필수 규칙 (npm, yarn 금지)
  - Dockerfile 패턴, CI/CD 패턴 추가

## [0.3.0] - 2026-01-31

### Added
- **PDCA Workflow Rule**: 체계적인 개발 사이클 (Plan → Design → Do → Check → Act → Report)
  - Match Rate 기반 품질 게이트 (≥90% 통과, 70-89% 자동 수정, <70% 설계 재검토)
  - Gap Analysis 자동 트리거 ("맞아?", "확인해", "설계대로야?")
  - `.pdca-status.json` 상태 추적
- **새로운 스킬 3개**:
  - `/web-design-guidelines` - Vercel Web Interface Guidelines 기반 UI/UX 리뷰 (100+ 규칙)
  - `/composition-patterns` - React Compound Components 패턴 가이드
  - `/gap-analysis` - 설계-구현 비교 및 Match Rate 계산
- **PDCA 템플릿 4개**:
  - `templates/plan.template.md` - 기능 계획 문서
  - `templates/design.template.md` - 설계 문서
  - `templates/analysis.template.md` - Gap 분석 리포트
  - `templates/report.template.md` - 완료 리포트
- **훅 스크립트**:
  - `scripts/post-write-check.sh` - 파일 작성 후 Convention 체크
  - `scripts/pre-compact-save.sh` - 컴팩션 전 상태 저장
- `templates/hooks.json` - SuperClaude 훅 설정 예시

### Changed
- **CLAUDE.md**:
  - Auto-Invoke 테이블에 UI 리뷰(`/web-design-guidelines`) 추가
  - Frontend 도메인에 `/composition-patterns`, `/web-design-guidelines` 추가
  - Review 워크플로우에 `/web-design-guidelines` 추가
- **RULES.md**:
  - Auto-Skill Invocation Rule에 PDCA Check/Act 트리거 추가
  - Quick Reference에 PDCA Workflow 의사결정 트리 추가
  - IMPORTANT 우선순위에 PDCA 관련 규칙 추가

## [0.2.0] - 2025-01-30

### Added
- **Document Skills**: Word, PDF, PowerPoint, Excel 문서 처리 스킬 추가
  - `skills/document-skills/docx/` - OOXML 기반 Word 문서 생성/편집
  - `skills/document-skills/pdf/` - PDF 폼 처리 스크립트
  - `skills/document-skills/pptx/` - PowerPoint 프레젠테이션 생성
  - `skills/document-skills/xlsx/` - Excel 스프레드시트 처리
- **CONTEXTS.md**: DEV/REVIEW/RESEARCH/PLANNING 컨텍스트 모드 상세 문서
- **CONVENTIONS.md**: Python, TypeScript, React, CSS 등 네이밍 컨벤션 가이드
- **PATTERNS.md**: API Response, Repository, Custom Hooks 등 재사용 가능한 코드 패턴
- **KNOWLEDGE.md**: PM Agent ROI, Parallel Execution, 트러블슈팅 가이드
- **BUSINESS_PANEL_EXAMPLES.md**: 비즈니스 패널 사용 예시 및 통합 패턴
- **BUSINESS_SYMBOLS.md**: 비즈니스 분석용 심볼 시스템
- **RESEARCH_CONFIG.md**: Deep Research 설정 및 최적화 옵션
- `scripts/statusline.sh`: 상태바 스크립트
- `templates/`: 템플릿 파일 디렉토리
- 다양한 스킬 리소스 추가:
  - `skills/frontend-design/LICENSE.txt`
  - `skills/internal-comms/examples/`
  - `skills/mcp-builder/reference/`, `scripts/`
  - `skills/skill-creator/scripts/`
  - `skills/theme-factory/themes/`, `theme-showcase.pdf`

### Changed
- **디렉토리 구조 단순화**:
  - `core/` 디렉토리 제거 → 파일들을 루트로 이동
  - `optional/` 디렉토리 제거 → 파일들을 루트로 이동 또는 통합
- **MCP 문서 통합**:
  - `optional/MCP_Context7.md`, `MCP_Magic.md` 등 7개 파일 → `MCP_SERVERS.md`로 통합
- **MODE 문서 통합**:
  - `optional/MODE_Brainstorming.md`, `MODE_Orchestration.md` 등 7개 파일 → `MODES.md`로 통합
- **스킬 파일 리네임**:
  - `skills/*/skill.md` → `skills/*/SKILL.md` (대문자로 통일, 28개 파일)
- README.md 전면 개편:
  - 프로젝트명: My Claude Config → SuperClaude++
  - GitHub URL 업데이트
  - 새로운 기능 문서화
  - 설치 방법 개선

### Removed
- `core/` 디렉토리 (내용은 루트로 이동)
- `optional/` 디렉토리 (내용은 루트로 이동 또는 통합)
- 개별 MCP 서버 문서 (MCP_SERVERS.md로 통합)
- 개별 MODE 문서 (MODES.md로 통합)

### Fixed
- **install.sh 디렉토리 구조 보존 버그 수정**:
  - 기존 설치 시 이전 파일과 새 파일이 혼합되던 문제 해결 (백업 후 정리)
  - `cp -r` trailing slash 버그로 스킬 디렉토리가 평탄화되던 문제 수정
  - 이제 모든 30개 스킬이 올바른 디렉토리 구조로 설치됨

## [0.1.0] - 2025-01-29

### Added
- 초기 릴리스: SuperClaude++ 프레임워크
- **Core Framework**:
  - CLAUDE.md - 엔트리 포인트
  - FLAGS.md - 플래그 시스템
  - RULES.md - 행동 규칙
  - PRINCIPLES.md - 엔지니어링 원칙
  - MODES.md - 행동 모드
  - MCP_SERVERS.md - MCP 서버 가이드
- **Agents**: 19개 전문가 에이전트
- **Skills**: 28개 스킬
- **Commands**: 50+ 슬래시 커맨드
- MIT 라이선스

---

## Version History Summary

| 버전 | 날짜 | 주요 변경 |
|------|------|----------|
| 3.6.0 | 2026-12-15 | Impeccable 벤더링 18종 → upstream 플러그인 참조 선언(38→20 스킬), ui-ux-pro-max 2.2.3 → 2.15.0 재벤더링 |
| 3.5.0 | 2026-12-15 | 미사용 감축: MCP 서버 문서·플래그, 모델 기본 지식과 겹치는 스킬 5종, 비즈니스 패널, 레거시 플래그·--ctx 모드 제거(44→38 스킬, 9→8 에이전트), skill-matcher 하네스 프롬프트 오발화 수정 |
| 3.4.1 | 2026-12-03 | Fable 티어 반영(리뷰·리서치·보안 에이전트 model: inherit, 모델 선택 가이드), attribution.commit 설정으로 커밋 서명 제거 강제, 3.4.0 이후 보안 수정 배포 |
| 3.4.0 | 2026-10-06 | 공식 플러그인 레이아웃(.claude-plugin/, hooks/hooks.json, 자체 마켓플레이스), 첫 mod(attribution.text), 번들 중복 스킬 15종·/note·no-op 훅 제거(60→44 스킬, 16→10 훅), 훅 상태 파일을 ~/.claude/state로 |
| 3.3.0 | 2026-09-07 | 훅 계약 전면 수정 (stdin JSON/additionalContext/decision:block), sync-global 스크립트·스킬 설치, config-doctor.sh, 훅 테스트+CI |
| 3.2.0 | 2026-08-20 | fluent-korean output style 참조 선언 통합 |
| 3.1.1 | 2026-08-11 | sync-global.sh settings.json 최상위 키 병합 |
| 3.1.0 | 2026-08-11 | Build Ladder 8단 + 과설계 함정 카탈로그 |
| 3.0.0 | 2026-07-31 | Harness-aware slim: 상시 로드 -66%, 스킬 139→60, 에이전트 23→9, skill-matcher 오탐 수정 |
| 2.3.0 | 2026-05-20 | `/grill-with-docs` 통합 (도메인 모델 stress-test), 루트 CONTEXT.md |
| 2.2.0 | 2026-05-14 | `/goal` 통합 (빌트인 자율 루프 위임) |
| 2.1.0 | 2026-04-17 | Impeccable Design Language 18개 스킬 통합 |
| 2.0.0 | 2026-04-08 | System-enforced 패러다임: skill-rules 훅, AGENT.md frontmatter, Circuit Breaker |
| 0.9.7 | 2026-03-06 | 레포 경량화 (optional/ 중복 6파일 삭제, 코어 파일 교차 중복 제거 -13%) |
| 0.9.5 | 2026-02-24 | Core 파일 토큰 최적화 (RULES -26%, MODES -49%, optional/ 4파일 분리) |
| 0.9.4 | 2026-02-24 | Harness Engineering 통합 (Agent Struggle Report, Harness Mode, codebase-gc) |
| 0.9.3 | 2026-02-23 | Karpathy Guidelines 통합 (미시적 코딩 행동 규칙 7개 섹션) |
| 0.9.2 | 2026-02-19 | peon-ping 사운드 알림 통합, 포터블 설정 관리, 동기화 스크립트 |
| 0.9.0 | 2026-02-14 | `/audit` 스킬 추가 (프로젝트 고유 규칙 검증) |
| 0.8.4 | 2026-02-13 | Python 패키지 매니저 Poetry → uv 전환 |
| 0.8.1 | 2026-02-09 | Session Chaining → Auto Memory 전환 (내장 기능 활용) |
| 0.8.0 | 2026-02-09 | Superpowers 통합 + Auto-Invoke 확장 (17→24개) |
| 0.7.1 | 2026-02-06 | RULES.md 최적화 (42.3k → 17k, 60% 압축) |
| 0.7.0 | 2026-02-06 | Proactive Suggestion 추가 |
| 0.6.1 | 2026-02-04 | Progress Communication (자연어 표현, 마일스톤 박스) |
| 0.6.0 | 2026-02-04 | Agent Error Recovery (실패 복구, 재시도, 에스컬레이션) |
| 0.5.0 | 2026-02-04 | Orchestrator/Worker 패턴, Orchestration Pipeline 4단계 |
| 0.4.0 | 2026-02-02 | optional/ 디렉토리, 패키지 관리 규칙 (uv/pnpm 필수) |
| 0.3.0 | 2026-01-31 | PDCA Workflow, 새 스킬 3개, 템플릿 4개 |
| 0.2.0 | 2025-01-30 | Document Skills 추가, 디렉토리 구조 단순화 |
| 0.1.0 | 2025-01-29 | 초기 릴리스 |
