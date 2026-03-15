# AI-Native Development Workflow

## Overview

```
Human = Product Owner + Taste Reviewer
Agent = Developer + QA + Reporter
```

This document describes how AI agents develop features and fix bugs,
from receiving user feedback to shipping code.

---

## The Flow

```
┌─────────────────────────────────────────────────────────────────────┐
│                        TRIGGER                                      │
│                                                                     │
│   Chat Bot / GitHub Issue / Human Instruction                       │
│   "PDF download button doesn't work"                                │
│                                                                     │
└──────────────────────────┬──────────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────────┐
│  PHASE 1 · SETUP                                                    │
│                                                                     │
│   ┌──────────┐    ┌──────────────┐    ┌──────────────────┐         │
│   │ Worktree │───▶│ Pull Secrets  │───▶│ Dev Server Ready │         │
│   │ Created  │    │              │    │ (localhost:3000) │         │
│   └──────────┘    └──────────────┘    └──────────────────┘         │
│                                                                     │
│   Agent reads: CLAUDE.md + memory/*.md + past solutions             │
│                                                                     │
└──────────────────────────┬──────────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────────┐
│  PHASE 2 · TEST SPEC (TDD RED)                                     │
│                                                                     │
│   User feedback ──▶ Failing test case                               │
│                                                                     │
│   "PDF download not working"                                        │
│        │                                                            │
│        ▼                                                            │
│   ┌─────────────────────────────────────┐                           │
│   │ E2E test: click PDF button          │                           │
│   │   → assert: file downloaded         │                           │
│   │   → assert: no console errors       │                           │
│   │   → STATUS: ❌ FAILING              │                           │
│   └─────────────────────────────────────┘                           │
│                                                                     │
└──────────────────────────┬──────────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────────┐
│  PHASE 3 · IMPLEMENT                                                │
│                                                                     │
│   Agent plans → writes code → test goes green                       │
│                                                                     │
│   ┌────────────┐   ┌────────────┐   ┌────────────┐                │
│   │   Plan     │──▶│   Code     │──▶│   Test ✅   │                │
│   │ (research, │   │ (minimal   │   │ (red→green) │                │
│   │  memory)   │   │  changes)  │   │             │                │
│   └────────────┘   └────────────┘   └────────────┘                │
│                                                                     │
└──────────────────────────┬──────────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────────┐
│  PHASE 4 · SELF-VERIFY (agent-browser)                              │
│                                                                     │
│   Agent opens real browser, walks through the user flow:            │
│                                                                     │
│   ┌──────────┐   ┌──────────┐   ┌──────────┐   ┌──────────┐      │
│   │ Open     │──▶│ Fill     │──▶│ Generate │──▶│ Verify   │      │
│   │ landing  │   │ form     │   │ result   │   │ fix      │      │
│   │ 📸       │   │ 📸       │   │ 📸       │   │ 📸       │      │
│   └──────────┘   └──────────┘   └──────────┘   └──────────┘      │
│                                                                     │
│   Output: screenshots at each step + pass/fail verdict              │
│                                                                     │
└──────────────────────────┬──────────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────────┐
│  PHASE 5 · SUBMIT                                                   │
│                                                                     │
│   ┌─────────┐   ┌──────────────┐   ┌────────────┐                 │
│   │ Commit  │──▶│ Push + PR    │──▶│ Auto gates │                 │
│   │         │   │              │   │            │                 │
│   └─────────┘   └──────────────┘   │ • CI ✅    │                 │
│                                     │ • Claude  │                 │
│                                     │   Review ✅│                 │
│                                     │ • Lint ✅  │                 │
│                                     └─────┬──────┘                 │
│                                           │                        │
└───────────────────────────────────────────┼────────────────────────┘
                                            │
                                            ▼
┌─────────────────────────────────────────────────────────────────────┐
│  PHASE 6 · HUMAN TASTE CHECK                                       │
│                                                                     │
│   Agent produces a structured review packet:                        │
│                                                                     │
│   ┌─────────────────────────────────────────────────────────┐      │
│   │                                                         │      │
│   │  ✅ Automated (passed, human doesn't need to look)      │      │
│   │  ─────────────────────────────────                      │      │
│   │  • CI: pass                                             │      │
│   │  • E2E: pass (4 screenshots attached)                   │      │
│   │  • Regression: no failures                              │      │
│   │  • Claude Code Review: no issues                        │      │
│   │                                                         │      │
│   │  ⚠️  Needs Human Judgment                               │      │
│   │  ─────────────────────────────────                      │      │
│   │  • UX change: button shows loading state                │      │
│   │    [before.png] → [after.png]                           │      │
│   │  • New dependency: html2canvas-pro (MIT, 2MB)           │      │
│   │  • Output sample: [sample.pdf]                          │      │
│   │                                                         │      │
│   └─────────────────────────────────────────────────────────┘      │
│                                                                     │
│   Human reviews ONLY the ⚠️ section → Approve / Request changes    │
│                                                                     │
└──────────────────────────┬──────────────────────────────────────────┘
                           │
                           ▼
┌─────────────────────────────────────────────────────────────────────┐
│  PHASE 7 · SHIP + LEARN                                             │
│                                                                     │
│   ┌──────────┐   ┌───────────────┐   ┌──────────────────┐         │
│   │  Merge   │──▶│ Notify team   │──▶│ Write to memory  │         │
│   │  to main │   │ "Fixed!"      │   │ (lessons learned)│         │
│   └──────────┘   └───────────────┘   └──────────────────┘         │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

## Responsibility Matrix

| Phase | Agent | Human |
|-------|-------|-------|
| 0. Trigger | — | Provide feedback / confirm requirements |
| 1. Setup | worktree + secrets + dev server | — |
| 2. Test Spec | feedback → failing test | — |
| 3. Implement | memory → plan → code → green | — |
| 4. Self-Verify | browser E2E + screenshots + self-check | — |
| 5. Submit | commit → PR → trigger CI | — |
| 6. Taste Check | produce review packet | Review ⚠️ items only |
| 7. Ship | merge → notify → memory | approve merge |

---

## Flow Variants

The same pipeline adapts to different task types:

### Bug Fix
```
Trigger(light) → Setup → Test Spec(HEAVY) → Implement(HEAVY) → Self-Verify(HEAVY) → Submit → Taste(light) → Ship
```
Key: reproduce the bug as a failing test first.

### User Feedback Feature
```
Trigger(HEAVY/human) → Setup → Test Spec(HEAVY) → Implement(HEAVY) → Self-Verify(HEAVY) → Submit → Taste(HEAVY/human) → Ship
```
Key: human evaluates if the feature is worth building. Heavy taste check on UX.

### New Product Idea
```
Trigger(HEAVY/human+agent) → Setup → Test Spec(HEAVY) → Implement(HEAVY) → Self-Verify(HEAVY) → Submit → Taste(HEAVY/human) → Ship
```
Key: MUST discuss and confirm approach before opening worktree. May span multiple PRs.

### Infra Upgrade
```
Trigger(light) → Setup → Test Spec(light) → Implement(HEAVY) → Self-Verify(skip) → Submit(HEAVY/CI) → Taste(light) → Ship
```
Key: no user-facing flow to verify. CI is the primary safety net.

### Pure Refactor
```
Trigger(skip) → Setup → Test Spec(HEAVY/lock behavior) → Implement(HEAVY) → Self-Verify(skip) → Submit(HEAVY/review) → Taste(skip) → Ship
```
Key: write tests FIRST to lock existing behavior, then restructure.

---

## Worktree Setup Guide

### Prerequisites (one-time)

```bash
# 1. Claude Code
npm install -g @anthropic-ai/claude-code

# 2. Secrets management (optional, choose your tool)
brew install infisical/get-cli/infisical
infisical login

# 3. agent-browser (E2E verification)
# Available as a Claude Code skill
```

### Starting a New Task

```bash
# 1. Open Claude Code in the project root
cd /path/to/project
claude

# 2. If requirements are unclear, discuss first
> "Users report X. Let's discuss the approach."

# 3. Create a worktree (after approach is confirmed)
> /worktree fix-xxx

# This creates:
#   .claude/worktrees/fix-xxx/
#   └── isolated git branch: worktree-fix-xxx
#   └── inherits: CLAUDE.md, .claude/settings.json
#   └── inherits: memory files

# 4. Pull secrets into the worktree
> make secrets-pull

# 5. Install deps + start dev server
> pnpm install && pnpm dev

# 6. Give the task with acceptance criteria
> "Fix X. Acceptance: Y should happen when Z."
```

### Worktree Lifecycle

```
create ──▶ develop ──▶ PR ──▶ merge ──▶ cleanup
  │                                        │
  │  .claude/worktrees/fix-xxx/            │
  │  branch: worktree-fix-xxx              │
  │                                        │
  └────────────── auto-deleted ────────────┘
```

---

## Memory System

```
~/.claude/projects/<project>/memory/
├── MEMORY.md              # Index, always loaded (< 200 lines)
├── pdf-generation.md      # Lessons from PDF work
├── wechat-compat.md       # WeChat browser quirks
├── payment-flow.md        # Payment integration notes
└── debugging.md           # General debugging patterns
```

Key rule: **organize by problem domain, not by session**.
When agent A solves a WeChat issue, it writes to `wechat-compat.md`.
When agent B hits a WeChat issue later, it finds that file and builds on it.

---

## Core Principles

1. **Separate discussion from coding.** Chat to confirm approach, then open worktree.
2. **User feedback = test spec.** Every bug report becomes a failing test before code.
3. **Agent self-checks, doesn't wait for human.** Screenshots + data comparison + proactive reporting.
4. **Human reviews taste, not correctness.** CI + Claude Review handle correctness.
5. **One worktree = one task = one PR.** Atomic, reviewable, revertable. Session <5MB is healthy.
6. **Memory compounds.** Every solved problem makes the next one faster.

---

## Anti-Patterns

| Pattern | Symptom | Fix |
|---------|---------|-----|
| Discussion + coding mixed | Bloated session, many interruptions | Chat first, worktree after |
| No tests first | Multiple rounds of fixing | User feedback = failing test |
| Session context explosion | >10MB, context overflow | Atomic tasks, frequent memory writes |
| Human finds bugs agent missed | Rework after review | Agent self-check checklist |
