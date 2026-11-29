---
name: distill-what-worked
description: Turn a verified lesson into a durable instruction, check or skill. Use when a correction recurs, a confirmed fix is reusable, a project slice yields a lesson, or agent skills need creation or refinement.
---

# Distill What Worked

I want the next agent to pick up the lesson at the point where it can change behavior.

1. Find the real case, the wrong behavior and what changed the outcome. Check another occurrence or the owning source when possible. Separate a recurring preference from one project's stack or a temporary workaround.
2. Choose the home that gets used. Put enforceable behavior in the local check or script, project facts in the owning docs, and repeated cross-project behavior in a skill. A short use case and a concrete decision should fit on the first read.
3. For a skill, write a name people can remember, an honest trigger and one before-and-after example. Try a representative prompt that should activate it and a nearby prompt that should use another skill. Keep execution authority with the user and the project.
4. Check the instruction through its normal entrypoint and link to the owner of any executable rule. Capture the retained limitation when the evidence is partial.

**Example.** Several agents confused successful upload with acceptance. Put artifact validation in the release check, add the reusable wording to the release skill and link the actual check from the repo guide.

## Failure modes

- Copying a long postmortem into three files and giving each copy its own truth.
- Generalizing a package manager or model choice from a single workspace.
- Promoting a plausible explanation before verifying it.

[My skill scaffolding and eval tooling](https://github.com/mateonunez/new-skill).
