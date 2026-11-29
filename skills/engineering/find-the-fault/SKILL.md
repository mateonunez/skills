---
name: find-the-fault
description: Find the cause of a reproducible defect or regression. Use when a workflow breaks, a command reports the wrong state, behavior regresses, or the user asks to debug, reproduce, or explain a failure.
---

# Find the Fault

I want a confirmed failure path before a fix, with the original state and evidence intact.

1. Name the exact operation, identity, revision, environment and expected observation. Preserve logs and state. Reproduce through the caller that failed, or capture a bounded observation of the live failure when a replay would alter shared state.
2. Find the earliest point where observed state diverges. Follow callers, stored state and runtime events. Form the two likeliest explanations and choose an observation that distinguishes them. Keep context, inputs and timing comparable.
3. Fix the shared cause with the smallest change that preserves other callers. Capture the failing condition in a focused regression check when the existing suite would miss it.
4. Repeat the original path and a neighboring case. Say which failure actually reproduced, what changed and which environments or inputs remain unverified.

**Example.** A terminal lane says idle while its tool is still running. Read pane state and actual event order. Reproduce the late event, correct the transition and replay both normal completion and the late-event case.

## Failure modes

- Restarting, recreating or retrying before collecting the evidence you need.
- Inferring runtime behavior from a config flag or code path alone.
- Hiding the symptom with a timer, retry or UI label while state remains wrong.
