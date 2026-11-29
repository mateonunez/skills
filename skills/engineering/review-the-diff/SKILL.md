---
name: review-the-diff
description: Review a bounded diff against the requested behavior and actual callers. Use when reviewing a pull request, staged changes, or an exact revision before delivery.
---

# Review the Diff

I want the review to find what can change the user's outcome. Use the author's brief and the repository's own contracts.

1. Pin the base and candidate. Read the request, the diff and the closest documented decision. For local work, include the staged or unstaged scope the user actually asked you to review.
2. Follow changed entrypoints into consumers, fixtures and migrations. Check data already in use, compatibility, retries and concurrent writes where they matter. Exercise the normal path and the smallest check that would expose a suspected regression.
3. Check coverage against the request line by line. Compare source and build output when the change affects packaging or generated behavior. Attribute CI to the revision or tree it actually tested.
4. Return a verdict first. For each finding, give location, impact and a concrete trigger. Prioritize correctness, then documented conventions. Name unchecked paths that affect the verdict.

**Example.** A setting defaults to false for new rows. Check existing records, both readers and the migration before calling the default safe. Cite the caller that would change behavior.

## Failure modes

- Reviewing a diff without the request or its callers.
- Reporting a personal style preference as a repository requirement.
- Reusing green CI from an older revision or filling a review with speculative nits.
