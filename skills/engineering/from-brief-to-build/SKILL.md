---
name: from-brief-to-build
description: Turn a feature brief into the smallest complete change. Use when planning or implementing a non-trivial feature, when a brief names a goal and starting points, or when deciding what needs the owner's input.
---

# From Brief to Build

I want the agent to understand the path before changing it, then keep moving until the agreed outcome is verified.

1. Write down the observable outcome. Follow the entrypoint through the callers, state, permissions and runtime it touches. Read the nearest working example and the repo's instructions. Use prior notes as leads and check them against the current workspace.
2. Split routine decisions from choices that change the product, cost, permissions, public behavior or release scope. Resolve the routine decisions in the repo. For a consequential open choice, give two concrete options, your recommendation and the trade-off in one sentence. A settled brief can go straight to implementation.
3. For shared behavior, use `contract-first` to pin the promise and a counterexample before implementation. Take one complete path from input to visible result. Reuse the nearest working pattern, preserve existing callers and use the repo's test commands. Treat commits, publication and release as distinct actions with their own authorization.
4. Run the path the user will take. Report the result, the evidence and any remaining dependency on a person or environment. Continue through authorized checks and fixes.

**Example.** For “show import progress,” trace the current request and its recovery path. Reuse the existing status component. Ask about background continuation only if it changes what users can do. Exercise start, completion and failure on the running app.

For a delegated action, follow the decision past the happy path. Identify what the agent may change, how a person can inspect the consequence and what happens if the reply is lost. For example, after a publish request times out, reconcile the remote result before offering a retry that could publish twice.

## Failure modes

- Starting a second system before finding the one the repo already owns.
- Turning a settled brief into an interview or a setup problem into the main task.
- Treating a passing build or source merge as the requested runtime outcome.
