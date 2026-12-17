# Agent instructions

## Companion PRs

- **Backports:** the backport action was removed. When a PR targets `main` and
  the change applies to `stable/X.Y` branches, open the backport PR(s)
  in the same session, right away, without waiting for the merge. Open one PR
  per target branch, link it to the original PR, and review it in the same
  context as the original.
  Resolve target versions at backport time, never from a list written here.
  Read the [Camunda 8 release policy](https://docs.camunda.io/docs/reference/announcements-release-notes/release-policy/)
  and the release announcements: by default, the supported minors (the last
  three). Add an older minor only while it is under extended support (ESUP).
  Then keep only the versions that exist in this repo.
- **Docs:** when a PR changes user-visible behavior, configuration, values, or
  procedures, also open the matching PR in
  [camunda/camunda-docs](https://github.com/camunda/camunda-docs) (correct
  versioned folders) and cross-link both PRs.
- If no backport or docs PR is needed, state why in one line in the PR body.
