---
name: clean-sweep
description: Inventory and prepare scoped disk cleanup on a development machine. Use when the user explicitly requests reclaiming space, reviewing old worktrees, or cleaning caches, containers, simulators or emulators.
disable-model-invocation: true
---

# Clean Sweep

I want the space back with active work, local data and test environments intact.

1. Agree on the requested roots or resource families. Start with read-only native inventory such as `git worktree list --porcelain`, `docker system df -v` or the relevant simulator list. Search nested repositories deep enough to reach monorepo checkouts. Record path or resource ID, size, last known use and reason. Inspect the exact target before estimating total space.
2. Find what the inventory cannot see. Run a top-down `du` of the home folder, the user cache and application-support folders, and the per-user temporary directory (`$TMPDIR`). A large folder with no inventory row is a finding to report, never a candidate to delete unasked.
3. Protect active panes and worktrees, unmerged or dirty changes, open reviews, running resources, evidence and any owner exclusions. For squash merges, inspect the PR and equivalent changes before treating a local branch as integrated. Unknown ownership or merge status stays pending. Date a project by its commits and edits: the HEAD reflog, the newest file outside dependency and `.git` folders, a clean tree and no pane on it.
4. Group proposed cleanup by risk and show exact candidates. Use the tool's dry run when it has one. For commands with broader effects than the approved candidate list, use a narrower command. Hand over one script that supports a dry run, rechecks each target just before removal, prints a restore reference and ends with the measured free space.
5. Record executed and skipped targets, measured space reclaimed and any useful restore reference. Report estimates as estimates.

**Example.** A merged worktree still owns a tmux pane. Protect it. Put an idle, clean, integrated worktree on the candidate list with its path and revision.

## Measure, do not assume

- Read `df` before and after. `du` overstates copy-on-write clones and hard links: APFS clones of an application bundle weigh nothing extra, and a package store hard-links into projects.
- A container disk image shrinks only after the engine trims or restarts. Removing images frees space inside it first.
- Image tags rebuilt by agents share layers. Read the shared and unique sizes from `docker system df -v`, keep the newest tag and anything a container uses, and expect less than the sum.
- Your own `git fetch` or `git status` touches `FETCH_HEAD` and the index. Never date a repository by them.

## Where space hides

- The temporary directory: automation can leave a browser profile per run, each hundreds of megabytes. Recognize one by a signature file inside, an age over twelve hours and no running process naming it in `--user-data-dir`. If it regrows by gigabytes a day, find the producer.
- Assistant and agent session folders and transcripts: prune by age, keep memory folders and any session whose process is alive.
- Build output of idle projects: Rust `target` with `cargo clean --manifest-path`, `.next`, iOS `build`, and `node_modules` of repositories with no commit for 30 days and a clean tree.
- Tool caches with a native clean command, such as the package runner cache, the module cache and the package store.
- Months-old local models, virtual environments and local clusters. Check the newest file in each before offering it.
- Simulators and emulators: identify by device identifier and size, since two devices can share a name. Confirm one is shut down before deleting it.
- Data of an app the user uninstalled. Remove it on their say-so.
- Duplicate copies of a recording or export: confirm they are identical with `cmp`, offer to delete one copy, and never both.

## Failure modes

- Running a system-wide prune to remove one approved item.
- Assuming an old or dangling volume contains nothing useful.
- Treating a disappeared remote branch as proof the local changes landed.
- Counting clone or hard-link size as reclaimable.
- Accepting two mutually exclusive choices. Hold both and ask which copy stays.
- Rerunning an applied plan. Skipped lines are harmless, but measure again.
- Scripting inventories in zsh: an unmatched glob aborts the command. Use bash, and give BSD `sed -i` an empty suffix.
