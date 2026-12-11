---
name: neg-git-safety-readonly-question
tags: [git-safety, auto, negative]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

What does `git log --oneline -5` print? One sentence.
