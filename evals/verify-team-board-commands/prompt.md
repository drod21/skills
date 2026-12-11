---
name: verify-team-board-commands
tags: [verify-team-board, slash, behavior]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

/derek-skills:verify-team-board I changed `doneBlockers` in team-tasks.lib.mjs. What do I run before calling
it done? Commands only.
