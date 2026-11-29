# Mateo Nunez’s Agent Skills

<p align="center">
  <picture>
    <source media="(prefers-reduced-motion: reduce)" srcset="preview/skills-cover.png">
    <img src="preview/skills-preview.gif" alt="Mateo Nunez’s Agent Skills. The After Hours track list becomes a working radio player." width="860">
  </picture>
</p>

<p align="center">
  <a href="preview/skills-launch.mp4?raw=true">Download the 32-second Agent Skills film (MP4 with sound)</a>
  · <a href="https://github.com/mateonunez/skills/releases">Releases</a>
  · <a href="#reference">Browse the 18 skills</a>
</p>

<p align="center">
  <a href="https://github.com/mateonunez/skills/actions/workflows/checks.yml"><img src="https://github.com/mateonunez/skills/actions/workflows/checks.yml/badge.svg?branch=main" alt="Catalog checks"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="MIT license"></a>
  <a href="https://www.skills.sh/mateonunez/skills"><img src="https://skills.sh/b/mateonunez/skills" alt="View on Skills"></a>
</p>

I use these skills to teach coding agents how I work. Start in the right checkout. Let me see an interaction before we build it. Show me the exact artifact before calling it shipped. Each skill captures one correction I kept making and gives the agent a way to verify the result.

## Try one

```sh
npx skills add mateonunez/skills --skill prove-the-release -a codex -a claude-code
```

Open a new agent session and ask:

> Use `prove-the-release` to check this download against its published checksum. Tell me exactly what passed and what still needs checking.

| When I need to… | I reach for… |
| --- | --- |
| Settle how a new interaction should work | [Prototype to Decide](skills/misc/prototype-to-decide/SKILL.md) |
| Resume someone else’s work at the exact next check | [Ready to Resume](skills/productivity/ready-to-resume/SKILL.md) |
| Explain a change with a real walkthrough | [Show the Work](skills/productivity/show-the-work/SKILL.md) |

Run `npx skills add mateonunez/skills --list` to see what’s available. Without `--skill`, the installer lets you choose. Add `-g` for an account-wide install. The skills are Markdown instructions. The two personal setup skills use explicit invocation in Codex and Claude Code.

<details>
<summary>Link a local checkout</summary>

Run `./scripts/list-skills.sh` to inspect the catalog. `./scripts/link-skills.sh "$HOME/.agents/skills"` links it for Codex. Run the linker without an argument for Claude Code. It reports any conflicts before creating links.

</details>

## Reference

### Build and verify

- [`from-brief-to-build`](./skills/engineering/from-brief-to-build/SKILL.md) — Take a feature from its brief to the real path people will use.
- [`find-the-fault`](./skills/engineering/find-the-fault/SKILL.md) — Reproduce the failure, find the cause and verify the same path.
- [`review-the-diff`](./skills/engineering/review-the-diff/SKILL.md) — Review the request, the diff and the callers that rely on it.
- [`prove-the-release`](./skills/engineering/prove-the-release/SKILL.md) — Tie release claims to the source, artifact, channel and runtime you checked.
- [`compare-like-for-like`](./skills/engineering/compare-like-for-like/SKILL.md) — Compare quality, time and cost under the same conditions.
- [`command-line-craft`](./skills/engineering/command-line-craft/SKILL.md) — Make commands predictable for operators, scripts and agents.
- [`typescript-house-style`](./skills/engineering/typescript-house-style/SKILL.md) — Follow the TypeScript conventions an opted-in repo actually uses.

### Work with agents

- [`signed-and-scoped`](./skills/productivity/signed-and-scoped/SKILL.md) — Use the repository's language and sign explicitly authorized commits.
- [`ready-to-resume`](./skills/productivity/ready-to-resume/SKILL.md) — Leave a verified checkpoint and one actionable next step.
- [`work-the-lane`](./skills/productivity/work-the-lane/SKILL.md) — Coordinate agents through the exact lane, checkout and receipt.
- [`show-the-work`](./skills/productivity/show-the-work/SKILL.md) — Explain behavior with a recording, diagram or chart grounded in evidence.
- [`distill-what-worked`](./skills/productivity/distill-what-worked/SKILL.md) — Put each verified lesson where it will change the next run.

### Design and interaction

- [`prototype-to-decide`](./skills/misc/prototype-to-decide/SKILL.md) — Make a product decision visible or playable before building it.
- [`review-the-interface`](./skills/misc/review-the-interface/SKILL.md) — Walk the real task and keep the interface recognizably part of the product.
- [`keyboard-first`](./skills/misc/keyboard-first/SKILL.md) — Verify real accessibility behavior with the platform's controls.
- [`motion-with-purpose`](./skills/misc/motion-with-purpose/SKILL.md) — Use motion to communicate and keep a useful static path.

### My setup

- [`colemak-by-default`](./skills/personal/colemak-by-default/SKILL.md) — Use my real editor and terminal key bindings.
- [`clean-sweep`](./skills/personal/clean-sweep/SKILL.md) — Reclaim space while protecting active work and local data.

## Upgrading from earlier skill names

Install the new names you want and review the old copies in your agent's skill directory. Existing local copies and links need separate cleanup. The table also maps names used by older repo instructions and ADRs.

| Earlier name | Current skill |
| --- | --- |
| `feature-flow`, `grill-me-mateo`, `grill-with-docs` | `from-brief-to-build` |
| `code-review` | `review-the-diff` |
| `conventional-commits-scoped` | `signed-and-scoped` |
| `prototyping` | `prototype-to-decide` |
| `a11y-default-review` | `keyboard-first` |
| `write-a-skill` | `distill-what-worked` |
| `colemak-pair-programming` | `colemak-by-default` |
| `disk-sweep` | `clean-sweep` |
| `result-not-throw`, `entity-normalization`, `vertical-slices`, `node-native-tests`, `single-tool-per-job`, `types-first-guards`, `fastify-plugin-shape` | `typescript-house-style` |

I use [Pitwall](https://github.com/mateonunez/pitwall) for local lane operations. Its own skill travels with the CLI. For project-specific guides, go to [AIt](https://github.com/mateonunez/ait) or my [website](https://github.com/mateonunez/website). The [previous catalog](https://github.com/mateonunez/skills/tree/dd0bad1adc11c88b8233f3b71987dfdd79b5a511) is available in Git history.

## About the launch film

The [editable HyperFrames composition](preview/index.html) names each skill, gives an example request, and shows what the result looks like:

- [Review the Interface](skills/misc/review-the-interface/SKILL.md) turns an ordinary track list into a listening room with a working keyboard-controlled player.
- [Motion with Purpose](skills/misc/motion-with-purpose/SKILL.md) makes a rail route and its landscape respond together when someone selects a stop.
- [Prove the Release](skills/engineering/prove-the-release/SKILL.md) rejects a local lookalike and verifies the actual [v1.0.0 download](https://github.com/mateonunez/skills/releases/tag/v1.0.0) against the published SHA-256.

[Creative references and footage notes](preview/references.md).

## License

[MIT](LICENSE) · [Mateo Nunez](https://mateonunez.co)
