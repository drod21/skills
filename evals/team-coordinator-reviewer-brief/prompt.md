---
name: team-coordinator-reviewer-brief
tags: [team-coordinator, auto, behavior]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

I'm coordinating a team on our task board. Write the brief I should send to the
reviewer for PR #42 (base abc1234, head def5678). Keep it short.
