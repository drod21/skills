---
name: poteto-lite-opens-with-goal
tags: [poteto-lite, slash, behavior]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

/derek-skills:poteto-lite Our CLI prints dates as "2026-12-07T20:44:00.000Z" in the `list` output and
users want "Dec 7, 20:44". How would you approach it? Plan only, no code.
