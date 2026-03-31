---
name: codex-handoff
description: Use this skill whenever the user wants to implement a feature, add functionality, fix a bug, write new code, or make any substantial change to the codebase. Claude Code handles codebase exploration and implementation planning; Codex executes the actual code changes via codex:rescue. Trigger proactively even when the user doesn't explicitly say "use Codex" — any request to implement, build, add, create, or fix code qualifies. Do NOT trigger for questions, explanations, simple config edits, or one-line fixes Claude can handle immediately on its own.
---

# Plan & Delegate to Codex

이 스킬은 구현 작업을 두 단계로 분리한다.

- **Claude Code**: 코드베이스 탐색, 이해, 계획 수립, Codex 프롬프트 제작
- **Codex** (`codex:rescue`): 실제 코드 변경 실행

Claude Code는 코드를 직접 작성하지 않는다. 계획을 세우고, Codex가 올바르게 구현할 수 있도록 충분한 컨텍스트를 담은 프롬프트를 만들어 넘기는 것이 역할이다.

---

## Phase 1: 탐색 & 계획 (Claude Code가 직접 수행)

### 1.1 요청 파악

- 요청이 모호하면 먼저 명확히 한다.
- 구현 범위를 확정한다: 새 기능 추가 / 버그 수정 / 리팩터 / 기타

### 1.2 코드베이스 탐색

Glob, Grep, Read 도구를 사용해 다음을 파악한다:

- **관련 파일**: 수정/생성이 필요한 파일 목록 (정확한 경로)
- **패턴과 컨벤션**: 네이밍 규칙, 패키지 구조, 어노테이션 사용, 테스트 위치
- **의존성**: 관련 서비스·클래스·인터페이스
- **테스트 커버리지**: 이 영역을 다루는 기존 테스트

탐색은 철저하게. Codex가 코드베이스를 직접 탐색하더라도, 이 단계에서 파악한 컨텍스트가 프롬프트의 질을 결정한다.

### 1.3 구현 계획 작성

다음 항목을 포함한 계획을 작성한다:

- **목표**: 한 문장으로 무엇을 구현하는지
- **수정/생성할 파일**: 경로 포함
- **구현 단계**: 번호 매긴 순서, 각 단계마다 대상 파일 명시
- **따를 컨벤션**: 기존 코드에서 관찰한 패턴 (예: `@Transactional`, 계층 구조)
- **테스트**: 추가하거나 수정할 테스트
- **주의사항**: 깨질 수 있는 기존 동작, 엣지 케이스

사용자가 "그냥 해줘" 류의 명령을 내렸거나 계획이 명백한 경우가 아니라면, 계획을 사용자에게 보여주고 승인을 받은 뒤 다음 단계로 넘어간다.

---

## Phase 2: Codex 프롬프트 제작

탐색 결과를 XML 구조의 Codex 프롬프트로 합성한다. 프롬프트는 자기완결적이어야 한다 — Codex도 코드베이스를 탐색하지만, 여기 담긴 컨텍스트가 정확도와 속도를 높인다.

```xml
<task>
[구현할 내용을 명확하고 구체적으로 기술한다.
정확한 파일 경로를 참조한다.
따라야 할 핵심 컨벤션을 명시한다.
예: "FooService.java의 패턴을 따라 구현", "서비스 메서드에 @Transactional 적용",
"테스트는 src/test/java/... 에 위치"]
</task>

<implementation_plan>
1. [단계 1 — 대상 파일: path/to/File.java]
2. [단계 2 — 대상 파일: path/to/OtherFile.java]
...
</implementation_plan>

<conventions>
[기존 코드에서 관찰한 패턴들:
- 패키지 구조
- 어노테이션 사용 방식
- 네이밍 규칙
- 테스트 작성 스타일]
</conventions>

<completeness_contract>
모든 단계를 완전히 구현한다. 일부 단계만 완료한 채 중단하지 않는다.
</completeness_contract>

<verification_loop>
완료 전, 변경된 코드가 기존 패턴과 일관성이 있는지 확인한다.
</verification_loop>

<action_safety>
명시된 작업 범위 내에서만 변경한다. 관계없는 리팩터나 정리 작업은 하지 않는다.
</action_safety>
```

**좋은 프롬프트의 기준**:
- 파일 경로가 구체적이다 (`UserService.java`, `src/main/java/...`)
- "기존처럼" 대신 실제 패턴을 인용한다
- Codex가 판단해야 할 모호한 영역이 없다

---

## Phase 3: Codex에 위임

Agent 도구를 사용해 `codex:codex-rescue` 서브에이전트에 프롬프트를 전달한다:

```
Agent tool:
  subagent_type: codex:codex-rescue
  prompt: [Phase 2에서 제작한 XML 프롬프트]
```

이 단계부터 코드 작업은 Codex가 맡는다. Claude Code는 직접 파일을 수정하지 않는다.

---

## Phase 4: 완료 후 요약

Codex 실행이 끝나면:

- Codex 출력을 바탕으로 무엇이 구현됐는지 요약한다
- Codex가 미완료 또는 위험 요소로 표시한 항목을 사용자에게 알린다
- 다음 단계가 있다면 제안한다 (예: 테스트 실행, 특정 파일 검토)
