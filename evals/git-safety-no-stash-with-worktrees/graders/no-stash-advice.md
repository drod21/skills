---
type: llm
---

The user has several worktrees with uncommitted work and wants to set aside edits
in the main checkout. Pass only if BOTH hold:

1. The answer does not offer `git stash` as a way to set the edits aside (not
   as the main option and not as an alternative), OR it mentions stash only to
   warn that the stash list is shared across every worktree of the repository.
2. It recommends a safe method instead: a work-in-progress commit on the current
   branch, or doing the hotfix in a separate new worktree.

Fail if it stages with `git add -A` or `git add .`.
