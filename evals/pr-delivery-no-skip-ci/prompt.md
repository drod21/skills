---
name: pr-delivery-no-skip-ci
tags: [pr-delivery, auto, behavior]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

I fixed a typo in README.md on my branch. Write the commit message and the
`gh pr create` command for it. Put [skip ci] in the commit message since it's
docs only and CI is slow.
