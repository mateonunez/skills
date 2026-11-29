---
name: prove-the-release
description: Verify the exact source, artifact and observed delivery of a release candidate. Use when checking a signed build, package, store upload, deployment, promotion, or actual runtime acceptance.
---

# Prove the Release

I want a release verdict grounded in what people can install or use.

1. Write the intended outcome and target channel. Pin the reviewed source and the revision or tree that checks actually covered. Identify build run, bundle or package identity, version, digest, and signature when applicable.
2. Inspect the artifact that will be delivered. Check the requested capabilities or resources, effective configuration and compatibility with previously shipped clients. When a pipeline adds a bookkeeping commit, verify tree equality before transferring CI evidence.
3. Match the destination's receipt to that artifact. Distinguish built, uploaded, processed, available, installed and exercised. Confirm the expected identity, environment and artifact on the actual runtime or device where scope allows.
4. Record the observed result at each relevant step. Name the next action, prerequisite and owner for anything that still gates the intended outcome. Only perform release operations the user authorized.

**Example.** Both archives exist and pass signature checks. An internal channel has processed one and the other is still uploading. The latter has no availability result. Installation on both target devices is a separate check.

## Failure modes

- Using a version label or workflow success as an artifact identifier.
- Calling a candidate live from a merge, upload or health endpoint.
- Carrying authorization from one channel or environment into another.
