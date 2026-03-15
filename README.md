# Agentic Playbook

A complete workflow and setup guide for **AI-native software development** with Claude Code.

```
Human = Product Owner + Taste Reviewer
Agent = Developer + QA + Reporter
```

## Philosophy

1. **Separate discussion from coding.** Chat to confirm the approach, then open a worktree to write code. Never mix the two.
2. **User feedback = test spec.** Every bug report becomes a failing test before any code is written.
3. **Agent verifies its own work.** Browser screenshots and E2E results are produced by the agent, not by a human clicking around.
4. **Human reviews taste, not correctness.** CI + Claude Review handle correctness. Humans judge UX, copy, and product direction.
5. **Memory compounds.** Every solved problem makes the next similar problem faster to solve.
6. **One worktree = one task = one PR.** Atomic, reviewable, revertable.

## Quick Start

### 1. Bootstrap your project

```bash
# Run the init script in your project root
curl -fsSL https://raw.githubusercontent.com/RealPercival/agentic-playbook/main/setup/init.sh | bash
```

Or manually copy the templates:

```bash
# Copy templates into your project
cp setup/templates/CLAUDE.md.example ./CLAUDE.md        # Edit for your project
cp setup/templates/pr-review.yml .github/workflows/     # Claude Code PR review
mkdir -p ~/.claude/projects/<your-project>/memory
cp setup/templates/MEMORY.md ~/.claude/projects/<your-project>/memory/
```

### 2. Set up secrets (if using Infisical)

```bash
brew install infisical/get-cli/infisical
infisical login
```

### 3. Start working

```bash
# Open Claude Code in your project
cd /path/to/your-project
claude

# Discuss first (if requirements are unclear)
> "Users report that X is broken. Let's discuss the approach."

# Then create an isolated worktree
> /worktree fix-xxx

# Agent automatically: creates worktree → pulls secrets → installs deps → starts dev server

# Give the task with acceptance criteria
> "Fix X. Acceptance: Y should happen when Z."
```

## The Workflow

```
Trigger → Setup → Test Spec → Implement → Self-Verify → Submit → Taste Check → Ship + Learn
  │         │         │           │            │           │          │            │
Human    Agent     Agent       Agent        Agent       Auto      Human        Agent
```

### Visual Guide

Open [`docs/workflow.html`](docs/workflow.html) in your browser for the full visual workflow with:
- System architecture map
- 5 classic flow variants (bug fix, feature, new idea, infra, refactor)
- Role tags (Human / Agent / Auto) on every phase
- Real case studies and anti-patterns
- Setup instructions and memory organization

### Markdown Reference

See [`docs/workflow.md`](docs/workflow.md) for a text-based version.

## What's Included

```
agentic-playbook/
├── README.md                           # You are here
├── docs/
│   ├── workflow.html                   # Visual workflow (open in browser)
│   └── workflow.md                     # Markdown reference
├── setup/
│   ├── init.sh                         # Bootstrap script
│   ├── Makefile                        # Common make targets
│   └── templates/
│       ├── CLAUDE.md.example           # Project instructions template
│       ├── pr-review.yml               # GitHub Actions: Claude Code review
│       └── MEMORY.md                   # Memory index template
└── examples/
    └── fatery-workflow.html            # Real-world example with case studies
```

## Prerequisites

| Tool | Purpose | Install |
|------|---------|---------|
| [Claude Code](https://claude.ai/claude-code) | AI agent CLI | `npm install -g @anthropic-ai/claude-code` |
| [agent-browser](https://github.com/anthropics/agent-browser) | E2E browser verification | Available as Claude Code skill |
| [Infisical](https://infisical.com) (optional) | Secrets management | `brew install infisical/get-cli/infisical` |

## Flow Variants

The same pipeline adapts to different task types:

| Flow | Key Phases | Human Involvement |
|------|-----------|-------------------|
| Bug Fix | Test Spec (reproduce) → Implement → Verify | Light taste check |
| User Feedback Feature | Trigger (evaluate worth) → Full flow | Heavy taste check (UX) |
| New Product Idea | Discuss first! → Multi-worktree possible | Heavy at trigger + taste |
| Infra Upgrade | Implement → CI is safety net | Quick pass-through |
| Pure Refactor | Lock tests first! → Restructure | Skip taste (no UX change) |

## Anti-Patterns to Avoid

| Pattern | Symptom | Fix |
|---------|---------|-----|
| Discussion + coding mixed | 24MB session, 11 interruptions | Chat first, worktree after |
| No tests first | 6 rounds of fixing | User feedback = failing test |
| Session bloat | Context overflow, continuation needed | Atomic tasks, <5MB sessions |
| Human finds bugs | Agent missed obvious issues | Agent self-check checklist |

## License

MIT
