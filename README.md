<img align="right" src="./preview/neo-and-mio.svg" width="44" height="44" alt="">

# Agent skills

Borrow my workflows for Codex and Claude Code.

[Try one](#try-one) · [The Mate’s Way](#the-mates-way) · [Catalog](#reference) · [Launch film](#launch-film)

## Try one

Got a change ready for review? Run this in your project.

```sh
npx skills add mateonunez/skills \
  --skill review-the-diff \
  -a codex -a claude-code
```

Start a new session with a local change to review.

> Use `review-the-diff` on my local changes. Follow one changed behavior to its caller. What does the test prove? What would I still have to try myself? Leave the files alone.

## The Mate’s Way

For a behavior change, start with [Contract First](./skills/engineering/contract-first/SKILL.md). Install it in the project where the behavior lives.

```sh
npx skills add mateonunez/skills --skill contract-first -a codex -a claude-code
```

Open a new session and try a feature that already works on one client.

> Use `contract-first` to bring Mark as read to another interface. What identifies the result? Show what happens if a newer result arrives before confirmation. Run both examples against the existing and new clients.

To make this a project convention, put the following in the instructions your team and agents read. Link the project's existing contract index if it has one.

> Before changing behavior, update the owning contract and one counterexample. Verify the same decision at the producer and every affected reader. Report unsupported paths separately.

[One of my Pitwall tests](https://github.com/mateonunez/pitwall/commit/1504d4d29b335b3d16a39a240d0185f365511ed4) showed the command reached the terminal. Did the same conversation come back? [That took another check.](https://github.com/mateonunez/pitwall/pull/37)

Try a recovery check in this checkout.

```sh
bash scripts/test-link-skills.sh
```

The test protects existing files, restores one missing link and checks that running again changes nothing. It uses a temporary folder and exits quietly on success.

## What this looks like

| I want to know… | Skill | Example |
| --- | --- | --- |
| Does the logo still work as a link? | `motion-with-purpose` | [On my site](https://mateonunez.co/), move over the cats and press Enter. Try again from About with reduced motion. You should land on the home page either way. |
| Did the same conversation come back? | `review-the-diff` and `show-the-work` | [Pitwall’s PR artifact](https://github.com/mateonunez/pitwall/pull/42/artifacts/2) shows the terminal before exit, the saved session and the new terminal after resume. It names the synthetic fixture and the physical device check still to run. |
| Can a stranger try this project without an account? | `review-a-repository` | [OpenTimeline’s sample story](https://mateonunez.co/blog/opentimeline/story) gives visitors an example to explore before setup. Check that the README still gets them there. |
| What did the Mac preview actually ship? | `prove-the-release` | [Still’s preview release](https://github.com/mateonunez/still/releases/tag/v0.1.0-preview.2) gives the build, checksum and known limits. |

## Install and update

- Check the [releases](https://github.com/mateonunez/skills/releases) for a specific version.
- List available skills with `npx skills add mateonunez/skills --list`.
- Omit `--skill` to choose from the catalog. Add `-g` to install for your user account.
- Update an installed skill with `npx skills update review-the-diff`. Open a new agent session to load the updated instructions. [CLI reference](https://github.com/vercel-labs/skills/blob/main/docs/commands.md)
- Invoke [my personal skills](#my-setup) by name. They describe my preferences. The other skills follow the project you are working in.

<details>
<summary>Link a local checkout</summary>

Run `./scripts/list-skills.sh` to inspect the catalog. Use `./scripts/link-skills.sh "$HOME/.agents/skills"` for Codex or `./scripts/link-skills.sh` for Claude Code. These links follow edits in this checkout. Verify discovery in a new agent session. If Codex skips a linked skill, install a copy in an unused destination (for example, `cp -R skills/engineering/contract-first "$HOME/.agents/skills/"` after removing your own link). Copies need refreshing after edits.

If a name is taken, compare the two paths printed by the linker. Keep any local edits before choosing which copy to use. You can try the catalog in a separate empty directory with `./scripts/link-skills.sh /path/to/empty-directory`. After an interruption, rerun the same command. Correct links stay in place.

</details>

## Reference

### Build and verify

- [`contract-first`](./skills/engineering/contract-first/SKILL.md) — Define one behavior and test the same success and failure across clients.
- [`from-brief-to-build`](./skills/engineering/from-brief-to-build/SKILL.md) — Take a feature from its brief to the real path people will use.
- [`find-the-fault`](./skills/engineering/find-the-fault/SKILL.md) — Reproduce the failure, find the cause and verify the same path.
- [`review-the-diff`](./skills/engineering/review-the-diff/SKILL.md) — Trace the diff to its callers and decide which evidence belongs in a PR artifact.
- [`review-a-repository`](./skills/engineering/review-a-repository/SKILL.md) — Follow a project from its first command to the decision to maintain, hand off or retire it.
- [`prove-the-release`](./skills/engineering/prove-the-release/SKILL.md) — Tie release claims to the source, artifact, channel and runtime you checked.
- [`compare-like-for-like`](./skills/engineering/compare-like-for-like/SKILL.md) — Compare quality, time and cost under the same conditions.
- [`command-line-craft`](./skills/engineering/command-line-craft/SKILL.md) — Make commands predictable for operators, scripts and agents.
- [`typescript-house-style`](./skills/engineering/typescript-house-style/SKILL.md) — Follow the TypeScript conventions an opted-in repo actually uses.

### Work with agents

- [`signed-and-scoped`](./skills/productivity/signed-and-scoped/SKILL.md) — Use the repository's language and sign explicitly authorized commits.
- [`ready-to-resume`](./skills/productivity/ready-to-resume/SKILL.md) — Leave a verified checkpoint and one actionable next step.
- [`work-the-lane`](./skills/productivity/work-the-lane/SKILL.md) — Coordinate agents through the exact lane, checkout and receipt.
- [`show-the-work`](./skills/productivity/show-the-work/SKILL.md) — Show observed behavior with a capture, diagram or chart styled for the project.
- [`distill-what-worked`](./skills/productivity/distill-what-worked/SKILL.md) — Put each verified lesson where it will change the next run.

### Design and interaction

- [`prototype-to-decide`](./skills/misc/prototype-to-decide/SKILL.md) — Make a product decision visible or playable before building it.
- [`review-the-interface`](./skills/misc/review-the-interface/SKILL.md) — Walk the real task and keep the interface recognizably part of the product.
- [`keyboard-first`](./skills/misc/keyboard-first/SKILL.md) — Verify real accessibility behavior with the platform's controls.
- [`motion-with-purpose`](./skills/misc/motion-with-purpose/SKILL.md) — Use motion to communicate and keep a useful static path.

### My setup

- [`colemak-by-default`](./skills/personal/colemak-by-default/SKILL.md) — Use my real editor and terminal key bindings.
- [`mate-identity`](./skills/personal/mate-identity/SKILL.md) — Apply The Mate’s Way to my writing, design and software.
- [`clean-sweep`](./skills/personal/clean-sweep/SKILL.md) — Reclaim space while protecting active work and local data.

When I contribute upstream, I start with [what the maintainers want](https://github.com/platformatic/platformatic/issues/1796).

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

## Launch film

The film shows the original 18 skills. The [catalog](#reference) tracks the current set.

![Agent Skills film cover. The review-the-interface skill is paired with the After Hours listening-room preview.](preview/skills-cover.png)

[Watch the 32-second film (MP4 with sound)](preview/skills-launch.mp4?raw=true) · [See the silent animated preview (GIF)](preview/skills-preview.gif)

The [editable HyperFrames composition](preview/index.html) includes these examples.

- [Review the Interface](skills/misc/review-the-interface/SKILL.md) turns an ordinary track list into a listening room with a working keyboard-controlled player.
- [Motion with Purpose](skills/misc/motion-with-purpose/SKILL.md) makes a rail route and its landscape respond together when someone selects a stop.
- [Prove the Release](skills/engineering/prove-the-release/SKILL.md) rejects a local lookalike and verifies the actual [v1.0.0 download](https://github.com/mateonunez/skills/releases/tag/v1.0.0) against the published SHA-256.

[Creative references and footage notes](preview/references.md).

## License

[MIT](LICENSE) · [Mateo Nunez](https://mateonunez.co)
