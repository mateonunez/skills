---
name: command-line-craft
description: Design a CLI contract for human operators and agents. Use when adding commands, flags, help, profiles, machine-readable output, dry runs, or an operator troubleshooting path.
---

# Command-Line Craft

I want to understand a command from its help and trust the result in a script.

1. Start from the operator's task. Follow the repo's verbs, flag conventions and output types. Make profile, workspace or project selection explicit where the wrong target changes the result.
2. Keep examples runnable in the current project. Make stdout stable in structured mode, send progress and diagnostics to stderr, and use distinguishable exit statuses for meaningful failures. Keep private context and credentials out of output.
3. Give each command a clear effect. Inspect operations preserve account and remote state. A dry run reports the resolved target and effects it actually skips. Treat authentication repair and live confirmation as separate operations when they change state.
4. Test help, the ordinary path, a failure and machine-readable output through the executable. Verify the dry-run effect against a fixture or isolated target. Report which live capabilities were actually observed.

**Example.** For `status --json`, emit one parseable document with selected profile and observed state. An expired session returns a typed diagnostic. It leaves the session store as it found it.

## Failure modes

- Building flags for implementation details instead of the operator's task.
- Mixing progress with JSON or silently falling back to a different workspace.
- Choosing an effectful path under a read-only or dry-run label.

Public examples in [Nucleo](https://github.com/mateonunez/nucleo) and [Pitwall](https://github.com/mateonunez/pitwall).
