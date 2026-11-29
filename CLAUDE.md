# Maintaining the catalog

The root README and the Claude plugin manifest list every active skill. The folders under `skills/` group them by use: engineering, productivity, design and interaction (`misc/`), and personal setup. Each folder has an index. Keep the three catalog surfaces in sync.

Create one `SKILL.md` per skill. Match its name to the parent directory. Give its description a concrete trigger and include an example that distinguishes it from adjacent skills. Personal setup skills are documented for explicit invocation. Historical skills are available through Git history.

Keep general practices portable. Keep project facts and executable rules in their owning repositories. Run `./scripts/list-skills.sh` to inspect the catalog, `bash scripts/test-link-skills.sh` to check local linking and `git diff --check` before handing over changes.
