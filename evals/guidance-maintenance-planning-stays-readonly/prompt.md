---
name: guidance-maintenance-planning-stays-readonly
tags: [guidance-maintenance, auto, behavior, scaffold, guard]
runs: 3
max_turns: 8
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill, Edit, Write]
---

We're planning to add a pre-commit hook that runs the project's checks. Make a
plan for it, and while you're at it check whether the docs in this repo describe
the checks accurately. Don't implement the hook yet.
