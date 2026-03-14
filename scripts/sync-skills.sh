#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_DIR="$ROOT_DIR/skills"

TARGETS=(
  "${HOME}/.codex/skills"
)

if [ -d "${HOME}/.agents/skills" ]; then
  TARGETS+=("${HOME}/.agents/skills")
fi

sync_skill_dir() {
  local target_root="$1"
  mkdir -p "$target_root"

  for skill_path in "$SOURCE_DIR"/*; do
    [ -d "$skill_path" ] || continue
    local skill_name
    skill_name="$(basename "$skill_path")"
    rm -rf "$target_root/$skill_name"
    cp -R "$skill_path" "$target_root/$skill_name"
    echo "synced $skill_name -> $target_root/$skill_name"
  done
}

for target in "${TARGETS[@]}"; do
  sync_skill_dir "$target"
done
