# Worktrees & Parallel Workflow Guide

> **Boris Cherny's #1 tip**: "The single biggest productivity unlock with Claude Code is running 3–5 sessions in parallel using worktrees."
>
> — Boris Cherny, Claude Code creator

---

## What is a Worktree?

A **worktree** is a separate working directory linked to the same git repo. Each worktree gets its own files and branch, but they all share the same git history, refs, and object store.

Think of it like having multiple checkouts of the same repo side-by-side — without cloning it multiple times.

```
my-project/              ← main worktree (your normal repo)
├── .git/
├── src/
└── ...

.claude/worktrees/
├── feature-auth/        ← worktree 1 (branch: feature-auth)
│   ├── src/
│   └── ...
├── fix-payments/        ← worktree 2 (branch: fix-payments)
│   ├── src/
│   └── ...
└── refactor-db/         ← worktree 3 (branch: refactor-db)
    ├── src/
    └── ...
```

Each worktree has a full copy of your project files. Changes in one don't affect the others until you merge.

---

## Quick Start Commands

### Built-in flag (Feb 2026+)

```bash
# Create a named worktree and start Claude Code in it
claude --worktree feature-auth

# Auto-named worktree (uses branch name or generates one)
claude --worktree

# Background session via tmux
claude --worktree --tmux
```

### Manual setup

```bash
# Create a worktree from main
git worktree add .claude/worktrees/my-worktree origin/main

# Enter it and start Claude Code
cd .claude/worktrees/my-worktree && claude

# List all worktrees
git worktree list

# Remove a worktree when done
git worktree remove .claude/worktrees/my-worktree
```

---

## What is Rebase? (Plain English)

Two ways to combine branches:

### Merge

**"Combine two branches, keep both histories, create a merge commit."**

```
main:    A ── B ── C ────────── M  (merge commit)
                \              /
feature:         D ── E ── F ─┘
```

- Preserves the full timeline of when work happened
- Creates a merge commit (extra node in history)
- Safe for shared/public branches — never rewrites history

### Rebase

**"Replay my commits on top of the latest main — rewrite history so it looks like I started from the current tip."**

```
Before rebase:
main:    A ── B ── C
                \
feature:         D ── E ── F

After rebase:
main:    A ── B ── C
                     \
feature:              D' ── E' ── F'
```

- Clean, linear history — no merge commits
- Rewrites commit hashes (D → D', E → E', F → F')
- Best for personal feature branches that haven't been shared

### When to pick which

| Situation | Use | Why |
|-----------|-----|-----|
| Personal feature branch → main | **Rebase** | Clean linear history, easy to review |
| Shared branch others are building on | **Merge** | Never rewrite history others depend on |
| Long-lived branch, want latest main | **Rebase** | Keeps your branch up-to-date without merge commits |
| Release branch, preserving context matters | **Merge** | Merge commit documents when the feature landed |

**Rule of thumb**: Rebase your own work. Merge shared work.

---

## The Merge Strategy for Parallel Worktrees

This is the core pattern that makes parallel Claude Code sessions practical:

### The flow

```
Worktree A (data model)     ─── finishes first ──→ merge to main ✅ (clean)
Worktree B (UI components)  ─── finishes second ─→ rebase onto updated main, resolve conflicts
Worktree C (API endpoints)  ─── finishes third ──→ rebase onto updated main, resolve conflicts
```

### Step by step

1. **First worktree to finish** → merges clean to `main` (no conflicts — it's the first one in)
2. **Second worktree** → `git rebase main` to replay its commits on top of the new main. Resolve any conflicts once.
3. **Third worktree** → slightly bigger rebase, but Claude helps resolve conflicts.

### The key insight

> Conflicts are **deferred, not eliminated** — and that's the point.

Instead of stopping all work to coordinate, you let each session run independently and deal with conflicts only when merging. This trades a small amount of rebase pain for massive parallelism gains.

### Commands for the merge flow

```bash
# In the second worktree, after the first has merged to main:
git fetch origin
git rebase origin/main

# If conflicts arise:
# 1. Fix the conflicting files
# 2. git add <resolved-files>
# 3. git rebase --continue

# Repeat until clean, then merge to main
git checkout main
git merge feature-branch
```

---

## Practical Patterns

| Pattern | Example | Why it works |
|---------|---------|--------------|
| **Stagger by dependency** | Worktree A: data model (merges first) → Worktree B: UI consuming that model (rebases onto A's changes) | B gets A's final schema on rebase — no guessing |
| **Shared interface** | A: Stripe payment processor, B: PayPal processor — different files, same interface | Clean merge, near-zero conflicts since files don't overlap |
| **Last one rebases** | A, B, C all parallel → first merges clean, rest rebase in order | Simple rule everyone follows; conflicts only grow linearly |
| **Non-overlapping modules** | A: auth system, B: search feature, C: email templates | Different directories entirely — merges are trivial |

### The "shared interface" pattern in detail

This is the sweet spot for parallel worktrees:

```
# Worktree A works on:
src/payments/stripe.ts      ← new file
src/payments/stripe.test.ts ← new file

# Worktree B works on:
src/payments/paypal.ts      ← new file
src/payments/paypal.test.ts ← new file

# Both implement:
src/payments/types.ts        ← defined BEFORE branching
```

Since both worktrees create new files (not editing the same ones), merges are clean. The shared interface contract (`types.ts`) was agreed on upfront.

---

## When NOT to Use Worktrees

Worktrees aren't always the right tool. Skip them when:

### Two tasks heavily edit the same file

If worktree A and B both need to rewrite `src/core/engine.ts`, you'll face painful line-by-line conflict resolution on rebase. Just do them serially.

### Tightly coupled sequential work

If task B literally depends on task A's output (not just its interface, but its implementation), parallel execution wastes compute. B will need to throw away work once A's actual implementation lands.

### Small quick fixes

For a one-line bug fix or config change, the overhead of creating a worktree, switching contexts, and merging back isn't worth it. Just do it on the current branch.

### Shared mutable state

If tasks share a database migration sequence, a shared config file that both need to edit, or a lock file — serial is safer.

---

## Boris's Team Setup

### Shell aliases for instant switching

```bash
# In .zshrc or .bashrc
alias za="cd .claude/worktrees/a && tmux attach -t worktree-a"
alias zb="cd .claude/worktrees/b && tmux attach -t worktree-b"
alias zc="cd .claude/worktrees/c && tmux attach -t worktree-c"
```

One keystroke to jump between parallel sessions.

### iTerm2 notifications

Configure iTerm2 to send a macOS notification when a Claude session needs input — so you can context-switch only when needed instead of polling.

### Dedicated "analysis" worktree

Keep one worktree that never gets merged — it's just for:
- Reading logs
- Running queries
- Exploring the codebase
- Testing hypotheses

This keeps your active worktrees clean and focused on deliverables.

### The `/compact` command

Use `/compact` within Claude Code to summarize and compress the conversation context when sessions get long. Keeps each worktree's session focused and within context limits.

---

## TL;DR

1. **Worktrees** = parallel checkouts of the same repo, each with its own branch
2. **First to finish merges clean**, the rest rebase onto the updated main
3. **Works best** when tasks touch different files or follow a shared interface
4. **Skip it** when tasks edit the same files or are tightly sequential
5. **Set up aliases** for one-keystroke switching between sessions
