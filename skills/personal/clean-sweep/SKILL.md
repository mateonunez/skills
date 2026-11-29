---
name: clean-sweep
description: Inventory and prepare scoped disk cleanup on a development machine. Use when the user explicitly requests reclaiming space, reviewing old worktrees, or cleaning caches, containers, simulators or emulators.
disable-model-invocation: true
---

# Clean Sweep

I want the space back with active work, local data and test environments intact.

1. Agree on the requested roots or resource families. Start with read-only native inventory such as `git worktree list --porcelain`, `docker system df -v` or the relevant simulator list. Record path or resource ID, size, last known use and reason. Inspect the exact target before estimating total space.
2. Protect active panes and worktrees, unmerged or dirty changes, open reviews, running resources, evidence and any owner exclusions. For squash merges, inspect the PR and equivalent changes before treating a local branch as integrated. Unknown ownership or merge status stays pending.
3. Group proposed cleanup by risk and show exact candidates. Use the tool's dry run when it has one. For commands with broader effects than the approved candidate list, use a narrower command. Give the user the exact commands to run after approval. Recheck identities and active state just before any authorized removal.
4. Record executed and skipped targets, measured space reclaimed and any useful restore reference. Report estimates as estimates.

**Example.** A merged worktree still owns a tmux pane. Protect it. Put an idle, clean, integrated worktree on the candidate list with its path and revision.

## Failure modes

- Running a system-wide prune to remove one approved item.
- Assuming an old or dangling volume contains nothing useful.
- Treating a disappeared remote branch as proof the local changes landed.
