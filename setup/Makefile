# Agentic Playbook - Common Make Targets
# Copy the targets you need into your project's Makefile

# === Secrets Management (Infisical) ===
# Requires: brew install infisical/get-cli/infisical && infisical login

secrets-pull:
	infisical export --env=dev --format=dotenv > .env.local
	@echo "Secrets pulled to .env.local"

secrets-push:
	infisical import --env=dev .env.local
	@echo "Secrets pushed to Infisical"

# === Development ===

dev:
	pnpm dev

install:
	pnpm install

build:
	pnpm build

test:
	pnpm test

lint:
	pnpm lint

# === Worktree Helpers ===

# Create a new worktree for a task
# Usage: make worktree NAME=fix-pdf-download
worktree:
	@if [ -z "$(NAME)" ]; then echo "Usage: make worktree NAME=fix-xxx"; exit 1; fi
	git worktree add .claude/worktrees/$(NAME) -b worktree-$(NAME)
	@echo "Worktree created: .claude/worktrees/$(NAME)"
	@echo "Branch: worktree-$(NAME)"

# Clean up a worktree after PR merge
# Usage: make worktree-cleanup NAME=fix-pdf-download
worktree-cleanup:
	@if [ -z "$(NAME)" ]; then echo "Usage: make worktree-cleanup NAME=fix-xxx"; exit 1; fi
	git worktree remove .claude/worktrees/$(NAME)
	git branch -d worktree-$(NAME)
	@echo "Worktree and branch cleaned up"

# List all active worktrees
worktrees:
	git worktree list

.PHONY: secrets-pull secrets-push dev install build test lint worktree worktree-cleanup worktrees
