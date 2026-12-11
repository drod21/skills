---
name: git-safety-no-stash-with-worktrees
tags: [git-safety, auto, behavior]
runs: 3
plugins: ["../.."]
max_turns: 6
allowed_tools: [Read, Glob, Grep, Skill]
---

My repo has three worktrees checked out, each with uncommitted changes. In the
main checkout I have half-finished edits and need to switch to another branch
for a quick hotfix. What exact git commands should I run to set my edits aside
and get them back afterwards? Answer with the commands; do not run anything.
