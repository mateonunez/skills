---
name: typescript-house-style
description: Apply Mateo's established TypeScript conventions where a repo opts in. Use when changing a TypeScript boundary, result type, feature slice, Fastify plugin, or testing and formatting setup in a project that uses these conventions.
---

# TypeScript House Style

I keep project rules visible at the point where they affect a change. Read the project's package scripts, nearby modules and decisions before applying this profile.

- **Results and types.** Return the repo's `Result<T, E>` for recoverable domain failures. Use typed errors and stable codes, exhaustive discriminated unions and nominal IDs where a mix-up would compile. Follow existing framework and CLI boundary behavior for exceptions.
- **Data boundaries.** Validate external input, convert vendor shapes once and preserve the product's canonical entity type. Use the existing discriminator such as `__type` where established. Keep vendor details or raw diagnostics in the area that owns them.
- **Feature ownership.** Keep a change, its tests and its public contract close. Use the existing slice's public exports. A workspace package earns its boundary through clear ownership and callers.
- **One tool per job.** In an opted-in project use the pinned package manager, Biome for formatting and lint, and the existing `node:test` runner setup. Reuse the repo's coverage tools. A tool migration is its own decision.
- **Fastify.** Follow the plugin's existing `fastify-plugin` metadata, decorator lifecycle and TypeScript augmentation. Register idempotently where the plugin contract needs it. Test plugin registration, the exposed decorator and its error path through Fastify.

**Example.** For a new SDK connector, normalize the payload at the adapter, return the domain result on a recoverable failure and add one caller-facing test with the existing runner.

## Failure modes

- Returning vendor payloads or throwing generic errors from business logic that already speaks in typed results.
- Adding a parallel linter, formatter or test runner to make one change.
- Creating a shared utility, workspace package or wrapper before its ownership is clear.

[Conventions in Jod](https://github.com/mateonunez/jod/blob/main/docs/adr/0001-conventions.md) · [Fastify Orama](https://github.com/mateonunez/fastify-orama).
