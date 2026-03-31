#!/bin/bash
# Claude Codex Skills - 설치 스크립트
# ~/.claude/skills/ 에 심볼릭 링크를 생성합니다

SKILLS_DIR="$HOME/.claude/skills"
REPO_SKILLS="$(cd "$(dirname "$0")/skills" && pwd)"

mkdir -p "$SKILLS_DIR"

echo "Installing skills from $REPO_SKILLS → $SKILLS_DIR"
echo ""

for skill_dir in "$REPO_SKILLS"/*/; do
  [ -d "$skill_dir" ] || continue
  skill_name=$(basename "$skill_dir")
  target="$SKILLS_DIR/$skill_name"

  if [ -e "$target" ] && [ ! -L "$target" ]; then
    echo "  SKIP  $skill_name (already exists, not a symlink)"
  else
    ln -sfn "$skill_dir" "$target"
    echo "  OK    $skill_name"
  fi
done

echo ""
echo "Done."
