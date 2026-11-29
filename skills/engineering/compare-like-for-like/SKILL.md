---
name: compare-like-for-like
description: Compare options or measure a change with repeatable evidence. Use when benchmarking competing models, tools or implementations, measuring a before-and-after change, or comparing latency or cost.
---

# Compare Like for Like

I want to know which choice works best for the constraint we actually have.

1. Define the decision, primary measure, quality floor and what counts as a failure. Use the same input, workload, output check and environment. If modes, hardware or sample sizes differ, report the comparable subset first.
2. Save versions, configuration, units, timestamps and sample counts. Measure end-to-end time and cost where available. Verify output correctness independently before ranking it. Keep warm and cold runs, simulated and physical runs, and trace subtotals distinct.
3. Summarize with a sourced table or chart when it conveys the comparison. Include misses and unknowns. Report exploratory samples as exploratory. State the winner for each meaningful constraint and which choice follows from the user's goal.

**Example.** Two approaches process the same clip. One is faster and cheaper but misreads a critical field. Report its advantage and the quality failure, then recommend the option appropriate for a correctness-first workflow.

## Failure modes

- Comparing differently configured runs as if they used the same test.
- Confusing elapsed time, token counts and actual spend.
- Promoting a prototype or one clean run into a reliable performance claim.
