---
name: ready-to-resume
description: Leave or resume a checkpoint another person or agent can pick up precisely. Use when handing off, pausing or resuming work, or switching agents.
---

# Ready to Resume

I want a reader to restart at the next decision or check, without replaying the whole session.

For a handoff, record:

- **Intent and scope** — requested outcome and work the reader can continue.
- **Checkpoint** — repository, checkout, branch and revision, plus uncommitted changes or the exact artifact involved.
- **Evidence** — latest verified result and where to find the actual check or capture.
- **Next** — one concrete action, who owns it, the required access or decision and the observation that closes it.

Put the update in the existing source the reader uses. Keep the scope and authorization as they were. When resuming, reread the checkpoint, verify the actual checkout, identity and runtime, then continue from the next check. Resolve inconsistencies against current evidence.

**Example.** “Playlist opens and starts track two in the fixture. Branch `fix/playlist-context`, two local edits. Next: press Skip in the same playlist and verify track three plays.”

## Failure modes

- Leaving a task name and a transcript instead of a usable checkpoint.
- Starting from the currently active checkout without comparing it to the handoff.
- Treating a historical receipt or a handoff as permission to deploy or change shared state.
