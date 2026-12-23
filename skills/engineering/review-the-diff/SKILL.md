---
name: review-the-diff
description: Review a bounded diff against the requested behavior and actual callers. Use when reviewing a pull request, staged changes, an exact revision before delivery, or preparing review evidence for GitHub PR Artifacts.
---

# Review the Diff

I want the review to find what can change the user's outcome. Use the author's brief and the repository's own contracts.

1. Pin the base and candidate. Read the request, the diff and the closest documented decision. For local work, include the staged or unstaged scope the user actually asked you to review.
2. For shared behavior, replay the `contract-first` counterexample against the producer and affected readers. Follow changed entrypoints into consumers, fixtures and migrations. Check data already in use, compatibility, retries and concurrent writes where they matter. Exercise the normal path and the smallest check that would expose a suspected regression.
3. Check coverage against the request line by line. Compare source and build output when the change affects packaging or generated behavior. Attribute CI to the revision or tree it actually tested.
4. Return a verdict first. For each finding, give location, impact and a concrete trigger. Prioritize correctness, then documented conventions. Name unchecked paths that affect the verdict.

**Example.** A setting defaults to false for new rows. Check existing records, both readers and the migration before calling the default safe. Cite the caller that would change behavior.

## GitHub PR Artifacts

When preparing or updating a PR, identify what the reviewer needs to decide. Produce an artifact when a capture, reproduction, benchmark or test report gives the reviewer evidence they would otherwise need to reconstruct. When the diff and PR description already carry the answer, keep the evidence there.

Default to a short Markdown report. Title it after the behavior under review, lead with the observed result, link the strongest evidence and name one concrete next check if a material gap remains. Use `show-the-work` for visuals. Give evidence its actual revision and environment, label synthetic data and distinguish expected behavior from observations. Check that screenshots, logs and links are appropriate for the PR's audience.

Publish only when authorized for the target PR. Resolve its URL and head SHA, and identify the full commit SHA the primary evidence describes. For working-tree evidence with uncommitted changes, keep the report local until a matching revision is available. If the PR head has advanced, label the evidence with the older revision or refresh it before publishing.

```sh
gh pr-artifact publish "$pr_url" --name "$artifact_name" --body-file report.md --commit "$verified_sha"
```

Use a stable name per report. For images or video, reference the relative files in Markdown and pass one `--attach` per file. Use `gh pr-artifact view` on the returned artifact to confirm the published content, commit and attachment links, then share its URL. The [GitHub guide](https://docs.github.com/en/pull-requests/how-tos/review-pull-requests/adding-artifacts-to-a-pull-request) covers CLI setup.

## Failure modes

- Reviewing a diff without the request or its callers.
- Reporting a personal style preference as a repository requirement.
- Reusing green CI from an older revision or filling a review with speculative nits.
