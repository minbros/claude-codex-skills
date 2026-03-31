# claude-codex-skills

Codex 플러그인 연동 관련 Claude Code 스킬 모음입니다.

## 스킬 목록

| 스킬 | 설명 |
|------|------|
| [codex-handoff](skills/codex-handoff/SKILL.md) | Claude Code가 계획을 세우고 Codex에 코딩을 위임하는 워크플로우 |

## 사전 요구사항

이 스킬들은 **Codex 플러그인 for Claude Code**가 설치되어 있어야 동작합니다.

### 1. 요구 환경

- **ChatGPT 구독 (Free 포함) 또는 OpenAI API 키**
- **Node.js 18.18 이상**

### 2. Codex 플러그인 설치

```bash
/plugin marketplace add openai/codex-plugin-cc
/plugin install codex@openai-codex
/reload-plugins
/codex:setup
```

> 자세한 내용은 [openai/codex-plugin-cc](https://github.com/openai/codex-plugin-cc) 참고

### 3. Codex 로그인 (미인증 상태인 경우)

```bash
!codex login
```

---

## 설치

```bash
git clone https://github.com/minbros/claude-codex-skills ~/claude-codex-skills
chmod +x ~/claude-codex-skills/install.sh
~/claude-codex-skills/install.sh
```

## 업데이트

```bash
cd ~/claude-codex-skills
git pull
```

심볼릭 링크 방식이라 `git pull`만으로 자동 반영됩니다.

## 새 장치에 설치

```bash
git clone https://github.com/minbros/claude-codex-skills ~/claude-codex-skills
~/claude-codex-skills/install.sh
```
