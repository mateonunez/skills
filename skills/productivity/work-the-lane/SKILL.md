---
name: work-the-lane
description: Coordinate concurrent coding-agent work with exact workspace ownership and receipts. Use when assigning a bounded agent task, checking an active tmux lane, restoring a lane, or reconciling work across agents.
---

# Work the Lane

I work across live terminal workspaces. The named lane and checkout decide where a task belongs.

1. Resolve the actual lane, pane and checkout by name. Inspect current branch, dirty state and the most recent relevant signal before interpreting a title or dashboard status. Use the installed tool's documented read-only commands. [Pitwall skill](https://github.com/mateonunez/pitwall/tree/main/skills/pitwall)
2. Give the receiving lane a goal, allowed scope, files or resources it owns, and the receipt you expect. Let that lane use its own context, tool access and authority. Note any dependency or shared files before work starts.
3. Treat other lanes, occupied resources and owner processes as active work. Confirmation to inspect a lane covers inspection. Obtain the user's say before acting in another lane or changing its state.
4. Read back the exact result and terminal state. An acknowledged assignment is still pending. If a tool or identity blocks one lane, keep the independent work moving and surface the specific blocker.

**Example.** The dashboard shows two similar lane titles. Resolve the named pane and cwd, then ask that lane to verify the regression and return its revision, observed behavior and evidence.

## Failure modes

- Sending input to the active pane because its title looks right.
- Substituting a different lane's credentials or treating an acknowledgment as completion.
- Relaunching or rewriting a workspace during passive diagnosis.
