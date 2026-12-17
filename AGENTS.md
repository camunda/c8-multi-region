# Agent instructions

## Companion PRs

- **Backports:** the backport action was removed. When a PR targets `main` and
  the change applies to maintained release branches, open the backport PR(s)
  in the same session, right away, without waiting for the merge. Open one PR
  per target branch, link it to the original PR, and review it in the same
  context as the original.
  Target versions follow the [Camunda 8 release policy](https://docs.camunda.io/docs/reference/announcements-release-notes/release-policy/):
  by default the three supported minors (today 8.10, 8.9, 8.8). Include 8.7
  and 8.6 only while they are under extended support (ESUP). Check that page
  before each backport: it is the source of truth.
- **Docs:** when a PR changes user-visible behavior, configuration, values, or
  procedures, also open the matching PR in
  [camunda/camunda-docs](https://github.com/camunda/camunda-docs) (correct
  versioned folders) and cross-link both PRs.
- If no backport or docs PR is needed, state why in one line in the PR body.
