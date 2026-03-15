#!/usr/bin/env bash
set -euo pipefail

# Agentic Playbook - Project Bootstrap
# Adds AI-native workflow files to an existing project.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="${1:-.}"

echo "=== Agentic Playbook: Bootstrapping project ==="
echo "Target: $PROJECT_DIR"
echo ""

cd "$PROJECT_DIR"

# 1. GitHub Actions: Claude Code PR Review
mkdir -p .github/workflows
if [ ! -f .github/workflows/pr-review.yml ]; then
  cp "$SCRIPT_DIR/templates/pr-review.yml" .github/workflows/pr-review.yml
  echo "[+] Created .github/workflows/pr-review.yml"
else
  echo "[=] .github/workflows/pr-review.yml already exists, skipping"
fi

# 2. CLAUDE.md (project instructions)
if [ ! -f CLAUDE.md ]; then
  cp "$SCRIPT_DIR/templates/CLAUDE.md.example" CLAUDE.md
  echo "[+] Created CLAUDE.md (edit this for your project)"
else
  echo "[=] CLAUDE.md already exists, skipping"
fi

# 3. Memory directory
MEMORY_DIR="$HOME/.claude/projects/$(pwd | sed 's|/|-|g')/memory"
mkdir -p "$MEMORY_DIR"
if [ ! -f "$MEMORY_DIR/MEMORY.md" ]; then
  cp "$SCRIPT_DIR/templates/MEMORY.md" "$MEMORY_DIR/MEMORY.md"
  echo "[+] Created memory index at $MEMORY_DIR/MEMORY.md"
else
  echo "[=] Memory index already exists, skipping"
fi

# 4. Gitignore additions
GITIGNORE_ENTRIES=(
  ".env.local"
  ".infisical.json"
  ".claude/worktrees/"
)

touch .gitignore
for entry in "${GITIGNORE_ENTRIES[@]}"; do
  if ! grep -qF "$entry" .gitignore; then
    echo "$entry" >> .gitignore
    echo "[+] Added $entry to .gitignore"
  fi
done

# 5. GitHub secret reminder
echo ""
echo "=== Setup Complete ==="
echo ""
echo "Next steps:"
echo "  1. Edit CLAUDE.md for your project specifics"
echo "  2. Add GitHub secret: CLAUDE_CODE_OAUTH_TOKEN"
echo "     (Settings → Secrets → Actions → New repository secret)"
echo "     Get token from: https://console.anthropic.com/"
echo "  3. Start Claude Code: cd $(pwd) && claude"
echo "  4. Give it a task: > /worktree fix-xxx"
echo ""
