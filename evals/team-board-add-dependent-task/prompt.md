---
name: team-board-add-dependent-task
tags: [team-board, auto, behavior]
runs: 3
max_turns: 6
plugins: ["../.."]
allowed_tools: [Read, Glob, Grep, Skill]
---

On our team task board, task 3 is the backend fix. Give me the exact command to
add a QA task that verifies that fix and can't start until task 3 is done. The
acceptance is "the upload suite passes". Don't run it.
