---
name: signed-and-scoped
description: Prepare commit subjects and PR titles from repository history. Use when asked to suggest a commit subject, title a PR, inspect staged scope, or create an explicitly authorized signed commit.
---

# Signed and Scoped

I want history to say what changed in the project's own language, and each write to happen on my word.

1. Check the current diff and staged paths. Read recent commit subjects, recent PR titles when relevant, and the repo's scope catalogue or commitlint configuration. Use a scope already established for this change.
2. Use `type(scope): imperative subject` for my commits. Keep it specific enough to understand in a log. Use the repository's existing PR title format.
3. Treat staging, committing, pushing, opening a PR or issue, merging and releasing as distinct operations. Perform the requested operation within its current scope. Creating a commit needs explicit authorization for this work.
4. When authorized to commit, use a GPG-signed commit with one subject line and verify the resulting signature and staged scope. A proposed subject can be returned directly.

**Example.** If the diff changes PR layout checks and history uses `ci`, propose `fix(ci): run layout smoke checks on pull requests`.

## Failure modes

- Borrowing an old approval or taking “go ahead” as permission to create history.
- Inventing a scope before checking the catalogue.
- Adding a commit body, authorship trailers or tool attribution to the user's published work.
