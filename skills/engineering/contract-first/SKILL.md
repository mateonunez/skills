---
name: contract-first
description: Define a shared behavior once and prove it across interfaces. Use when changing observable behavior in a contract-first project, adding a client or adapter, reconciling inconsistent states or permissions, or specifying how an action survives retries and reconnects.
---

# Contract First

I want a second client to know what to do without reading the first client's implementation.

1. Find the owning rule in the project's instructions, vocabulary, contracts and tests. Trace one real producer and every affected reader. Name the decision they share and the differences each interface owns. For a behavior-preserving refactor, reuse the existing contract and tests.
2. Write the smallest observable promise in the owning place. Use the project's terms. If an executable example already expresses it, extend that example. Separate current behavior from a proposed change. A contract-only request ends with the contract, examples and supported coverage.
3. Pair a success with a counterexample that changes one fact. For actions, identify who can act, the exact target, what must still be true at dispatch and what survives rejection. Distinguish acceptance, completion and uncertain delivery. For reads, distinguish an empty result from an unavailable source.
4. Before implementing, show the current behavior against the example. For a regression, see the relevant assertion fail. Change the owner once. Keep gestures, transport details and vendor-specific evidence in adapters. If an old reader cannot safely handle the change, define its fallback or migration first.
5. Run the same case through the producer and affected readers. Prefer a shared synthetic fixture with independent expected outcomes. Verify a visible result and the absence of an unintended side effect. Report the contract location, checks run, unsupported interfaces and remaining runtime gaps.

**Example.** A reviewer opens revision A on a phone. Revision B arrives before the reviewer confirms on the desktop. Reading A must leave B unread. Replay the same two revisions through both clients and check the stored result. A successful response alone cannot prove which revision changed.

**Keep it small.** A new shortcut can reuse an existing action contract. A new endpoint needs a transport mapping only where it changes what a caller supplies or observes. Avoid a new schema, framework or document for every change.
