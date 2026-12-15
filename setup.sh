#!/usr/bin/env bash
set -euo pipefail

REPO_SKILLS="$(cd "$(dirname "$0")/skills" && pwd)"
MARKER=".managed-by-skills-repo"

# Antigravity はシンボリックリンク先が保護境界で拒否されるため実体コピー、Claude は従来通りシンボリックリンク
TARGET_SPECS=(
  "copy:${ANTIGRAVITY_SKILLS_DIR:-$HOME/.gemini/config/skills}"
  "symlink:${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
)

for spec in "${TARGET_SPECS[@]}"; do
  mode="${spec%%:*}"
  target="${spec#*:}"
  mkdir -p "$target"

  # 1. リポジトリ内のスキルを配置（既存の別スキルは保護）
  for skill_md in "$REPO_SKILLS"/*/SKILL.md; do
    [[ -f "$skill_md" ]] || continue
    src="$(dirname "$skill_md")"
    name="$(basename "$src")"
    dest="$target/$name"

    if [[ "$mode" == "copy" ]]; then
      if [[ -L "$dest" && "$(readlink "$dest" 2>/dev/null || true)" == "$REPO_SKILLS/"* ]]; then
        rm "$dest"
      elif [[ -e "$dest" && ! -f "$dest/$MARKER" ]]; then
        echo "SKIP  $dest (already exists)"
        continue
      fi

      rm -rf "$dest"
      cp -R "$src" "$dest"
      printf '%s\n' "$src" > "$dest/$MARKER"
      echo "SYNC  $dest <- $src"
    else
      if [[ -d "$dest" && ! -L "$dest" && -f "$dest/$MARKER" ]]; then
        rm -rf "$dest"
      elif [[ -e "$dest" && "$(readlink "$dest" 2>/dev/null || true)" != "$src" ]]; then
        echo "SKIP  $dest (already exists)"
        continue
      fi

      ln -sfn "$src" "$dest"
      echo "LINK  $dest -> $src"
    fi
  done

  # 2. 削除されたスキル（管理マーカー付き実体 or 壊れたシンボリックリンク）を掃除
  for entry in "$target"/*; do
    [[ -e "$entry" || -L "$entry" ]] || continue
    name="$(basename "$entry")"
    if [[ -L "$entry" && ! -e "$entry" && "$(readlink "$entry" 2>/dev/null || true)" == "$REPO_SKILLS/"* ]]; then
      rm "$entry"
      echo "CLEAN $entry"
    elif [[ -d "$entry" && ! -L "$entry" && -f "$entry/$MARKER" && ! -f "$REPO_SKILLS/$name/SKILL.md" ]]; then
      rm -rf "$entry"
      echo "CLEAN $entry"
    fi
  done
done
