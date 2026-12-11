---
name: derek-mode-evidence-separation
tags: [derek-mode, slash, behavior]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

/derek-skills:derek-mode Write my completion report for the camera-capture feature. Facts: unit tests
pass (42/42), the iOS build compiles in CI, I haven't run it on a simulator or a
phone, and the PR has no review yet.
